package com.example.demo.controller;

import com.example.demo.model.Garantia;
import com.example.demo.service.GarantiaService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/garantias")
public class GarantiaController {

    private final GarantiaService service;

    public GarantiaController(GarantiaService service) {
        this.service = service;
    }

    @PostMapping
    public ResponseEntity<Garantia> criar(@RequestBody Garantia garantia) {
        return ResponseEntity.ok(service.salvar(garantia));
    }

    @GetMapping
    public ResponseEntity<List<Garantia>> listar() {
        return ResponseEntity.ok(service.listarTodos());
    }

    @DeleteMapping
    public ResponseEntity<Void> deletar(@RequestParam int garantiaid) {
        service.deletar(garantiaid);
        return ResponseEntity.noContent().build();
    }
}
