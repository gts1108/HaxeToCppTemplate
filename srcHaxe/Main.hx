import cxx.Ptr;
import haxe.Int64;
import Sys;

extern class NativeUtils
{
    @:native("get_address_int")
    static function get_address<T>(value:cxx.Ptr<T>):Int;
    @:native("mem_alloc")
    static function alloc(size:Any):Ptr<Void>;
}


@:cppFileCode('#include "native_utils.h"')
class Main
{
    static function main()
    {
        var x:Int = 5;
        var pointer:cxx.Ptr<Int> = x;
        var adress = NativeUtils.get_address(shit);
        var ptr = NativeUtils.alloc(4);
        trace("0x"+ StringTools.hex(adress));      
        trace("Hello,World!");
    }
}