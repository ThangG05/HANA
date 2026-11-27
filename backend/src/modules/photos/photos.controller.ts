import { Body, Controller, Get, Param, ParseUUIDPipe, Post, UploadedFile, UseInterceptors } from "@nestjs/common";
import { FileInterceptor } from "@nestjs/platform-express";
import { CurrentUser, DataScope } from "../../common/decorators/current-user.decorator.js";
import { RequirePermission } from "../../common/decorators/require-permission.decorator.js";
import type { AuthUser, PhamVi } from "../../common/types/auth-user.js";
import { TaiAnhDto } from "./dto/photo.dto.js";
import { PhotosService } from "./photos.service.js";

type AnhTaiLen = { buffer: Buffer; mimetype: string; size: number };

@Controller("appointments/:appointmentId/photos")
export class PhotosController {
  constructor(private readonly photos: PhotosService) {}

  @Get() @RequirePermission("tai_lieu", "xem")
  danhSach(@CurrentUser() user: AuthUser, @DataScope() pv: PhamVi, @Param("appointmentId", ParseUUIDPipe) id: string) {
    return this.photos.danhSach(user, pv, id);
  }

  @Post() @RequirePermission("tai_lieu", "them")
  @UseInterceptors(FileInterceptor("file", { limits: { fileSize: 10 * 1024 * 1024 } }))
  taiAnh(@CurrentUser() user: AuthUser, @DataScope() pv: PhamVi, @Param("appointmentId", ParseUUIDPipe) id: string, @Body() dto: TaiAnhDto, @UploadedFile() file: AnhTaiLen) {
    return this.photos.taiAnh(user, pv, id, dto, file);
  }

  @Get(":photoId/url") @RequirePermission("tai_lieu", "xem")
  xem(@CurrentUser() user: AuthUser, @DataScope() pv: PhamVi, @Param("appointmentId", ParseUUIDPipe) id: string, @Param("photoId", ParseUUIDPipe) photoId: string) {
    return this.photos.duongXem(user, pv, id, photoId);
  }
}
