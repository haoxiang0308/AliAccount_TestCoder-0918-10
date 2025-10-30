#!/usr/bin/env python3
# Exemplo de cliente Thrift

import sys
sys.path.append('gen-py')

from thrift import Thrift
from thrift.transport import TSocket
from thrift.transport import TTransport
from thrift.protocol import TBinaryProtocol

from exemplo.servico import ServicoUsuarios
from exemplo.servico.ttypes import *

try:
    # Criar socket para conexão com o servidor
    transport = TSocket.TSocket('localhost', 9090)

    # Criar transporte bufferizado
    transport = TTransport.TBufferedTransport(transport)

    # Criar protocolo
    protocol = TBinaryProtocol.TBinaryProtocol(transport)

    # Criar cliente
    client = ServicoUsuarios.Client(protocol)

    # Abrir transporte
    transport.open()

    # Testar o método ping
    print("Ping:", client.ping())

    # Criar um novo usuário
    usuario1 = Usuario(nome="João Silva", email="joao@example.com")
    sucesso = client.criarUsuario(usuario1)
    print("Usuário criado com sucesso:", sucesso)

    # Obter o usuário criado (agora com ID atribuído)
    # Primeiro, vamos obter a lista para ver o ID atribuído
    usuarios = client.listarUsuarios()
    if usuarios:
        usuario_criado = usuarios[0]  # O primeiro usuário criado
        print(f"Usuário criado - ID: {usuario_criado.id}, Nome: {usuario_criado.nome}, Email: {usuario_criado.email}")

        # Atualizar o usuário
        usuario_criado.email = "joao.silva@atualizado.com"
        sucesso = client.atualizarUsuario(usuario_criado)
        print("Usuário atualizado com sucesso:", sucesso)

        # Obter o usuário novamente para verificar a atualização
        usuario_atualizado = client.obterUsuario(usuario_criado.id)
        print(f"Usuário atualizado - ID: {usuario_atualizado.id}, Nome: {usuario_atualizado.nome}, Email: {usuario_atualizado.email}")

    # Listar todos os usuários
    print("\nLista de usuários:")
    todos_usuarios = client.listarUsuarios()
    for usr in todos_usuarios:
        print(f"  ID: {usr.id}, Nome: {usr.nome}, Email: {usr.email}")

    # Fechar transporte
    transport.close()

except UsuarioNaoEncontrado as e:
    print("Erro:", e.mensagem)
except Thrift.TException as tx:
    print("Erro Thrift:", tx.message)