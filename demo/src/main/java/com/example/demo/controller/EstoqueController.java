package com.example.demo.controller;

import com.example.demo.model.Estoque;
import com.example.demo.service.EstoqueService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/estoque")
public class EstoqueController {

    private final EstoqueService service;

    public EstoqueController(EstoqueService service) {
        this.service = service;
    }

    @PostMapping
    public ResponseEntity<Estoque> criar(@RequestBody Estoque estoque) {
        return ResponseEntity.ok(service.salvar(estoque));
    }

    @GetMapping
    public ResponseEntity<List<Estoque>> listar() {
        return ResponseEntity.ok(service.listarTodos());
    }

    @DeleteMapping
    public ResponseEntity<Void> deletar(@RequestParam int idcarro) {
        service.deletar(idcarro);
        return ResponseEntity.noContent().build();
    }
}
