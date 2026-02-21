package com.order.management.service;

import com.order.management.dto.CountyDto;
import com.order.management.entity.County;
import com.order.management.entity.State;
import java.util.List;

public interface StateCountyService {
    List<State> getAllStates();
    List<County> getCountiesByStateId(Long stateId);
    State getStateById(Long id);
    County getCountyById(Long id);
    List<CountyDto> getCountiesDtoByStateId(Long stateId);
}