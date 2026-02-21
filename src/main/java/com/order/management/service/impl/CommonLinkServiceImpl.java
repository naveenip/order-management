package com.order.management.service.impl;

import com.order.management.dao.CommonLinkDao;
import com.order.management.dto.CommonLinkDto;
import com.order.management.entity.CommonLink;
import com.order.management.service.CommonLinkService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Map;

@Service
public class CommonLinkServiceImpl implements CommonLinkService {

    @Autowired
    private CommonLinkDao commonLinkDao;

    @Override
    @Transactional
    public void createCommonLink(CommonLinkDto dto, String username) {
        Integer maxOrder = commonLinkDao.getMaxDisplayOrder();
        
        CommonLink commonLink = new CommonLink();
        commonLink.setName(dto.getName());
        commonLink.setUrl(dto.getUrl());
        commonLink.setUserId(dto.getUserId());
        commonLink.setPassword(dto.getPassword());
        commonLink.setNotes(dto.getNotes());
        commonLink.setDisplayOrder(maxOrder + 1);
        commonLink.setCreatedBy(username);
        commonLink.setCreatedDate(LocalDateTime.now());
        commonLink.setActive(true);
        
        commonLinkDao.save(commonLink);
    }

    @Override
    @Transactional
    public void updateCommonLink(CommonLinkDto dto, String username) {
        CommonLink commonLink = commonLinkDao.findById(dto.getId())
            .orElseThrow(() -> new RuntimeException("Common Link not found"));
        
        commonLink.setName(dto.getName());
        commonLink.setUrl(dto.getUrl());
        commonLink.setUserId(dto.getUserId());
        commonLink.setPassword(dto.getPassword());
        commonLink.setNotes(dto.getNotes());
        commonLink.setModifiedBy(username);
        commonLink.setModifiedDate(LocalDateTime.now());
        
        commonLinkDao.update(commonLink);
    }

    @Override
    @Transactional
    public void deleteCommonLink(Long id) {
        CommonLink commonLink = commonLinkDao.findById(id)
            .orElseThrow(() -> new RuntimeException("Common Link not found"));
        
        // Soft delete
        commonLink.setActive(false);
        commonLinkDao.update(commonLink);
    }

    @Override
    @Transactional(readOnly = true)
    public CommonLink getCommonLinkById(Long id) {
        return commonLinkDao.findById(id)
            .orElseThrow(() -> new RuntimeException("Common Link not found"));
    }

    @Override
    @Transactional(readOnly = true)
    public List<CommonLink> getAllCommonLinks() {
        return commonLinkDao.findAllActive();
    }

    @Override
    @Transactional
    public void reorderLinks(List<Map<String, Object>> orderData) {
        for (Map<String, Object> item : orderData) {
            Long id = Long.valueOf(item.get("id").toString());
            Integer order = Integer.valueOf(item.get("order").toString());
            commonLinkDao.updateDisplayOrder(id, order);
        }
    }
}