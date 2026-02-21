package com.order.management.service.impl;

import com.order.management.dao.CountyDao;
import com.order.management.dao.StateDao;
import com.order.management.dto.CountyDto;
import com.order.management.entity.County;
import com.order.management.entity.State;
import com.order.management.service.StateCountyService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.stream.Collectors;

@Service
public class StateCountyServiceImpl implements StateCountyService {

    @Autowired
    private StateDao stateDao;

    @Autowired
    private CountyDao countyDao;

    @Override
    @Transactional(readOnly = true)
    public List<State> getAllStates() {
        return stateDao.findAll();
    }

    @Override
    @Transactional(readOnly = true)
    public List<County> getCountiesByStateId(Long stateId) {
        return countyDao.findByStateId(stateId);
    }

    @Override
    @Transactional(readOnly = true)
    public State getStateById(Long id) {
        return stateDao.findById(id)
            .orElseThrow(() -> new RuntimeException("State not found"));
    }

    @Override
    @Transactional(readOnly = true)
    public County getCountyById(Long id) {
        return countyDao.findById(id)
            .orElseThrow(() -> new RuntimeException("County not found"));
    }
    
    @Override
    @Transactional(readOnly = true)
    public List<CountyDto> getCountiesDtoByStateId(Long stateId) {
        // Convert to DTO inside transaction while session is still open
        List<County> counties = countyDao.findByStateId(stateId);
        return counties.stream()
            .map(county -> new CountyDto(county.getId(), county.getName()))
            .collect(Collectors.toList());
    }
}