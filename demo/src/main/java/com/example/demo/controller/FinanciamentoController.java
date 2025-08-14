package com.example.demo.controller;

import com.example.demo.model.Financiamento;
import com.example.demo.service.FinanciamentoService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/financiamentos")
public class FinanciamentoController {

    private final FinanciamentoService service;

    public FinanciamentoController(FinanciamentoService service) {
        this.service = service;
    }

    @PostMapping
    public ResponseEntity<Financiamento> criar(@RequestBody Financiamento financiamento) {
        return ResponseEntity.ok(service.salvar(financiamento));
    }

    @GetMapping
    public ResponseEntity<List<Financiamento>> listar() {
        return ResponseEntity.ok(service.listarTodos());
    }

    @DeleteMapping
    public ResponseEntity<Void> deletar(@RequestParam int idfinanciamento) {
        service.deletar(idfinanciamento);
        return ResponseEntity.noContent().build();
    }
}
