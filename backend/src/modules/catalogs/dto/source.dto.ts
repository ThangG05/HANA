import { IsBoolean, IsOptional, IsString, MaxLength, MinLength } from "class-validator";

export class TaoNguonDto {
  @IsString() @MinLength(1) @MaxLength(80) kenh: string;
  @IsOptional() @IsString() @MaxLength(200) tenChienDich?: string;
  @IsOptional() @IsString() @MaxLength(100) maChienDich?: string;
}

export class SuaNguonDto {
  @IsOptional() @IsString() @MinLength(1) @MaxLength(80) kenh?: string;
  @IsOptional() @IsString() @MaxLength(200) tenChienDich?: string;
  @IsOptional() @IsString() @MaxLength(100) maChienDich?: string;
  @IsOptional() @IsBoolean() dangHoatDong?: boolean;
}
