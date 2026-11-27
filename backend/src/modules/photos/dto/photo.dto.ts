import { IsIn, IsOptional, IsUUID } from "class-validator";

export class TaiAnhDto {
  @IsIn(["anh_truoc", "anh_sau"]) loai: "anh_truoc" | "anh_sau";
  @IsOptional() @IsUUID() caId?: string;
}
