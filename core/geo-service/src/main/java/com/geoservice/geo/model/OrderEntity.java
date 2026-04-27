package com.geoservice.geo.model;


import java.time.LocalDateTime;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import lombok.Data;

@Data
@Entity
@Table(name = "delivery_orders")
public class OrderEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "delivery_latitude")
    private double latitude;

    @Column(name = "delivery_longitude")
    private double longitude;

    @Column(name = "desired_delivery_time")
    private LocalDateTime desiredDeliveryTime;

    private String status;
}
