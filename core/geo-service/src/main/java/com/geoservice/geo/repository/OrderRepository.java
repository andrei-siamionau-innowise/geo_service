package com.geoservice.geo.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.geoservice.geo.model.OrderEntity;

public interface OrderRepository extends JpaRepository<OrderEntity, Long> {
}
