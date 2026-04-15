package com.per4ai.order.controller;

import com.per4ai.dto.CustomerDTO;
import com.per4ai.order.client.CustomerFeignClient;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;
import java.util.stream.Collectors;

@RestController
public class OrderController {
    
    private final CustomerFeignClient customerFeignClient;

    public OrderController(CustomerFeignClient customerFeignClient) {
        this.customerFeignClient = customerFeignClient;
    }

    @GetMapping("/order-hello")
    public String orderHello() {
        // Now getting all customers via the DTO!
        List<CustomerDTO> customers = customerFeignClient.getAllCustomers();
        String names = customers.stream()
                .map(CustomerDTO::getName)
                .collect(Collectors.joining(", "));
        
        return "Order Service response + (Customers from DB: " + names + ")";
    }

    @GetMapping("/order-customer/{id}")
    public CustomerDTO getOrderCustomer(@PathVariable Long id) {
        // Get a specific customer by ID through the Feign Client
        return customerFeignClient.getCustomerById(id);
    }
}
