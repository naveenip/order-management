package com.order.management.service;

import com.order.management.dto.CommonLinkDto;
import com.order.management.entity.CommonLink;
import java.util.List;
import java.util.Map;

public interface CommonLinkService {
    void createCommonLink(CommonLinkDto dto, String username);
    void updateCommonLink(CommonLinkDto dto, String username);
    void deleteCommonLink(Long id);
    CommonLink getCommonLinkById(Long id);
    List<CommonLink> getAllCommonLinks();
    void reorderLinks(List<Map<String, Object>> orderData);
}