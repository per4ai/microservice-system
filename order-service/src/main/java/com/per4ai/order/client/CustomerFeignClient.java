package com.per4ai.order.client;

import com.per4ai.dto.CustomerDTO;
import org.springframework.cloud.openfeign.FeignClient;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;

import java.util.List;

@FeignClient(name = "customer-service", path = "/api/customers")
public interface CustomerFeignClient {

    @GetMapping("/{id}")
    CustomerDTO getCustomerById(@PathVariable("id") Long id);

    @GetMapping
    List<CustomerDTO> getAllCustomers();
}
