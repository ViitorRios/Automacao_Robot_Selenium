"""
Biblioteca personalizada para gerar dados fictícios usando Faker
Inclui geração de CPF brasileiro para testes
"""

from faker import Faker
import re

# Configura Faker para português brasileiro
fake = Faker('pt_BR')

def gerar_cpf():
    """
    Gera um CPF brasileiro válido usando Faker
    Retorna apenas os números (sem pontuação)
    """
    cpf_completo = fake.cpf()
    # Remove pontos e traços, mantendo apenas números
    cpf_numeros = re.sub(r'[^0-9]', '', cpf_completo)
    return cpf_numeros

def gerar_cpf_formatado():
    """
    Gera um CPF brasileiro válido com formatação (000.000.000-00)
    """
    return fake.cpf()

def gerar_nome():
    """
    Gera um nome brasileiro fictício
    """
    return fake.name()

def gerar_email():
    """
    Gera um email fictício
    """
    return fake.email()

def gerar_telefone():
    """
    Gera um telefone brasileiro fictício
    """
    return fake.phone_number()

def gerar_endereco():
    """
    Gera um endereço brasileiro fictício
    """
    return fake.address()