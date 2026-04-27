def test():
    import pylink
    device = "NRF5340_XXAA_APP"
    interface = "swd"
    jlink = pylink.JLink()
    jlink.open(serial_no=None)
    jlink.set_tif(pylink.enums.JLinkInterfaces.SWD)
    jlink.connect(device, verbose=True)
    print(jlink.ir_len())
    address = 0xe000e300
    num_words = 1
    wordsize = 32
    while True:
        ret = jlink.memory_read(address, num_units=num_words, nbits=wordsize) # nbits indicate bits of each unit
        print(ret)    
# test()


import multiprocessing

# 定义一个进程要执行的任务
def process_task(shared_var):
    import pylink
    device = "NRF5340_XXAA_APP"
    interface = "swd"
    jlink = pylink.JLink()
    jlink.open(serial_no=None)
    jlink.set_tif(pylink.enums.JLinkInterfaces.SWD)
    jlink.connect(device, verbose=True)
    print(jlink.ir_len())
    address = 0xe000e300
    num_words = 1
    wordsize = 32
    while True:
        ret = jlink.memory_read(address, num_units=num_words, nbits=wordsize) # nbits indicate bits of each unit
        print(ret)
        if (ret[0] > 0):
            value = ret[0]
            num = 0
            interrupts = []
            while value > 0:
                if (value & 0x1) == 1:
                    interrupts.append(num)
                num += 1
                
            with shared_var.get_lock():  # 获取锁，保证数据一致性
                shared_var.value = ret[0]
                print(f'Process: {shared_var.value}')

if __name__ == '__main__':
    # 创建一个共享变量，初始值为0
    shared_var = multiprocessing.Value('i', 0)
    
    # 创建并启动进程
    process = multiprocessing.Process(target=process_task, args=(shared_var,))
    process.start()
    
    # 在主进程中也可以读取或修改共享变量的值
    while True:
        with shared_var.get_lock():  # 获取锁
            if shared_var.value > 0:
                print(f'Main process: {shared_var.value}')
                shared_var.value = 0
    # 等待子进程结束
    process.join()
