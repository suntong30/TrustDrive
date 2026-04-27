#!/usr/bin/env python
# -*- coding: utf-8 -*-

def get_auxiliary_function_address():

    # ���ļ�����ȡ����
    with open('zephyr.asm', 'r') as file:
        lines = file.readlines()

    # ��ʼ������
    functions = {
        
    }
    _func = None
    _func_addr = None
    _func_body = ""
    _start = False
    # ����ÿһ��
    for line in lines:
        if line[0] != ' ' and ">:" in line:
            _start = True
            _data = line.split(' ')
            _func = _data[-1][1:-3]
            _func_addr = "0x" + _data[0]
            _func_body = []
            continue
        if _start == False:
            continue
        if ':' not in line:
            functions[_func] = {
                    "function_name": _func,
                    "address": _func_addr,
                    "body": _func_body
            }
            _start = False
        else:
            if line[0] == ' ':
                idx = 1
                while(line[idx] == ' '):
                    idx += 1
                _func_body.append(line[idx:])

    auxiliary_function_addresses = []
    name = "main"
    main_address = functions[name]['address']
    for line in functions[name]['body']:
        if "<auxiliary_function>" in line:
            _addr = line.split(':')[0]
            _addr = main_address[:-len(_addr)] + _addr
            auxiliary_function_addresses.append(_addr)
    print("auxiliary_function_address:", auxiliary_function_addresses)
    return auxiliary_function_addresses

if __name__=="__main__":
    get_auxiliary_function_address()