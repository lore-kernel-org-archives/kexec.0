Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69F9E606A31A
	for <kexec@archiver.kernel.org>; Thu, 10 Dec 2026 13:16:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G7QcCL8g;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g6HYi8MX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=G9DRHzTzOsAFqT/ZsqUl/wpm9QyJoA0GXCixrcF1U6E=; b=G7QcCL8gjbKWYi
	CJaJfAELguxNwhojvt2T8fzEzhb0u13uGScc1egFIkW+WmlOrCmR1Y8RjDC6HzcbA4CuQVivIUsaS
	IyFtFbhN8HIB2wEjSU5ZT6zCagHQe2+EOsweyDMi/B+8jAWtN0cL2dBN70kZbwtgQI/GSsTpyQdoE
	9Sxna+D21iObpmMKjRQkYelAn8nznRC59g2ZH1DJP4tUzxcJHkHgradSRr2cvpx9cA5YVMo4htOov
	A9L49VbGQWiIGzZWJYREzUdnkV6uBRrTjcMryGQ2qJUL7TvkiK6VCX8Zg+hFSG+Fs2+XDoBPvq/OH
	ER7J+8U06MmOf6h9XJPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbe0g-0000000FDT8-43dG;
	Thu, 10 Dec 2026 13:16:34 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbe0e-0000000FDSn-33TT
	for kexec@lists.infradead.org;
	Thu, 10 Dec 2026 13:16:32 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5C82A4050E;
	Thu, 10 Dec 2026 13:16:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F0EE1F0092B;
	Thu, 10 Dec 2026 13:16:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796908592;
	bh=G9DRHzTzOsAFqT/ZsqUl/wpm9QyJoA0GXCixrcF1U6E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g6HYi8MXY+vNZ+h0AMWec7uALGoXBTkMvi+q9rck5aVQDIPcIvEbI3yK29saSuITg
	 ziVK7VKZAaMmWzab9fb1kBZwgrz+iXEn5lWw09l7hDGYAznokYZmRspFgtkpauCbSQ
	 bZnwMmpyVpkF+FsxI09dQAEIDIgr1QUQbXL6kzGZi6qFf0GYkO79+rhky8YVJrrEjH
	 39i2HOPSierhyFIeNmu75W3/KujSXKQymrrbq30eo4RPybkZaf39hmVdEPX/Ajxw5q
	 6RH3THZcrp3XNP2zeP0T8/AJzyJ6tTAUyXpiyxFGNr1RZdXymDpO9eywMBRkX2/DPb
	 wICM8NcY0/9lg==
Message-ID: <sashiko-outbox-261129@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] arm64: kexec_file: register the EFI zboot loader
To: "Mukesh Pilaniya" <mpilaniy@redhat.com>, "Catalin Marinas" <catalin.marinas@arm.com>, "Will
 Deacon" <will@kernel.org>, "Mark Rutland" <mark.rutland@arm.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Baoquan He" <baoquan.he@linux.dev>, "Mike
 Rapoport" <rppt@kernel.org>, "Pasha Tatashin" <tatashin@kernel.org>, "Pratyush
 Yadav" <pratyush@kernel.org>, "Nick Terrell" <terrelln@fb.com>, "David
 Sterba" <dsterba@suse.com>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>
Cc: kexec@lists.infradead.org
In-Reply-To: <20261210-zboot-loader-v2-2-e1a0fffacd19@redhat.com>
References: <20261210-zboot-loader-v2-0-e1a0fffacd19@redhat.com>
 <20261210-zboot-loader-v2-2-e1a0fffacd19@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 13:16:31 +0000
X-BeenThere: kexec@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kexec.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kexec/>
List-Post: <mailto:kexec@lists.infradead.org>
List-Help: <mailto:kexec-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kexec>,
 <mailto:kexec-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "kexec" <kexec-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: kexec_file: missing cond_resched() in zboot_gunzip()
  inflate and CRC
- [Medium] arm64: kexec_file: zboot_load() header check allows ALIGN
  wrap to zero
--

commit f20b504ba23e19090c21acbc1eb40fefecbd60b3
Author: Mukesh Pilaniya <mpilaniy@redhat.com>

arm64: kexec_file: register the EFI zboot loader

This patch declares kexec_zboot_ops in asm/kexec.h and registers it ahead of
kexec_image_ops in kexec_file_loaders[] so kexec_file_load() can load EFI
zboot images.

> diff --git a/arch/arm64/kernel/machine_kexec_file.c b/arch/arm64/kernel/m=
achine_kexec_file.c
> index 14f453dd09465..58a8a6e67dca8 100644
> --- a/arch/arm64/kernel/machine_kexec_file.c
> +++ b/arch/arm64/kernel/machine_kexec_file.c
> @@ -23,6 +23,9 @@
>  #include <linux/vmalloc.h>
> =20
>  const struct kexec_file_ops * const kexec_file_loaders[] =3D {
> +#ifdef CONFIG_KEXEC_ZBOOT
> +	&kexec_zboot_ops,
> +#endif
>  	&kexec_image_ops,
>  	NULL
>  };

[Severity: Medium]
Can activating zboot_load() via kexec_zboot_ops stall the CPU during
decompression and CRC32 verification of large images?

zboot_gunzip() calls zlib_inflate(&strm, Z_FINISH) and crc32_le() across up
to ZBOOT_MAX_IMAGE_SIZE (1 GiB) without yielding.  On non-preemptible or
voluntarily preemptible kernels, this can trigger RCU CPU stalls or
softlockups, unlike the per-page cond_resched() loops in kernel/kexec_core.=
c.

Inflating in chunks with Z_NO_FLUSH, updating the CRC32 incrementally, and
calling cond_resched() between chunks would avoid both the stall and a seco=
nd
full-buffer read from memory.

[Severity: Medium]
Can the Image header check in zboot_load() allow kbuf->memsz to wrap to zero
when page-aligned in kexec_add_buffer()?

arch/arm64/kernel/kexec_zboot.c:zboot_load() {
	...
	h =3D image_buf;
	if (check_add_overflow(le64_to_cpu(h->image_size),
			       le64_to_cpu(h->text_offset), &memsz) ||
	    memsz < isize) {
	...
}

If a crafted Image header puts image_size + text_offset in
[ULONG_MAX - PAGE_SIZE + 2, ULONG_MAX] with a page-aligned negative
text_offset (e.g. image_size =3D PAGE_SIZE + 1, text_offset =3D -(2 * PAGE_=
SIZE)),
check_add_overflow() passes and ALIGN(kbuf->memsz, PAGE_SIZE) wraps to 0.

kexec_locate_mem_hole() then accepts a zero-sized hole at temp_start, and
image_load() shifts kernel_segment->mem +=3D text_offset below the allocated
RAM hole while setting kernel_segment->memsz -=3D text_offset to a positive
size.

For KEXEC_TYPE_DEFAULT, sanity_check_segment_list() does not verify that the
shifted segment stays in System RAM, so kexec_file_load() succeeds and
arm64_relocate_new_kernel() can copy the kernel into reserved or unmapped
memory on reboot.

Separately, comparing image_size + text_offset instead of image_size against
isize misses headers with image_size < isize before image_load() subtracts
text_offset back out.  Checking image_size >=3D isize and rejecting
ALIGN(..., PAGE_SIZE) overflow in zboot_load() (and image_load()) fixes bot=
h.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-zboot-load=
er-v2-0-e1a0fffacd19@redhat.com?part=3D2

