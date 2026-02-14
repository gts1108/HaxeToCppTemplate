import haxe.Int64;
import Sys;

extern class NativeUtils
{
    @:native("get_address_int")
    static function get_address_int(value:cxx.Ptr<Int>):Int;
    
}

@:cppFileCode('#include "native_utils.h"')
class Main
{
    static function main()
    {
        var x:Int = 5;
        var pointer:cxx.Ptr<Int> = x;
        var adress = NativeUtils.get_address_int(pointer);
        trace("0x"+ StringTools.hex(adress));      
        
        trace("Hello,World!");
    }
}