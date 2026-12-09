Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D781E606A33B
	for <kexec@archiver.kernel.org>; Wed,  9 Dec 2026 16:01:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A51XzQ4I;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=adaA1S1j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6dwrxkE9i21IgW7ssJ7Tsgamv4QjPHzqvktzRXXu7EY=; b=A51XzQ4IJ4JQHg
	3CTYmScT9VHFnW98kfYLuCD8V+yI7Nl9qsg03uFUMK0+Vki+WLnCLOIWcAIjyii7Tf/4NJuoSR9hd
	qRcth+W3OQvvfQi2uKS+33kZNaTbRrOYWj/joB8/Td9IadG1eU8uX/9mm/viylETFX/sCJtYnm/gW
	NdxzM1BRG1A8W3swjXDzKxvuzYr6g5Lszqb1x51Mky8VVoyP76JHObfnl65Zz0nskY666XVvqNfKO
	ojIURA3Bjgey181KPM3yNR1wDWig3Lmjd7592vfNxV0zFSExsib9ei6+Wyp6H1HbktQbDqKdg6SqI
	AqI3u5ihkcE1Vgg0k7Sg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbK6G-0000000CYqI-1lV7;
	Wed, 09 Dec 2026 16:01:00 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbK6F-0000000CYpd-0rav
	for kexec@lists.infradead.org;
	Wed, 09 Dec 2026 16:00:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EF36C42E6C;
	Wed,  9 Dec 2026 16:00:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5ABD11F0092B;
	Wed,  9 Dec 2026 16:00:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796832058;
	bh=6dwrxkE9i21IgW7ssJ7Tsgamv4QjPHzqvktzRXXu7EY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=adaA1S1jhyNldFamTLGpqheg/2JRz+qtt2BhoHr4R7/+gtFsalKmTOVbgXNW3TmF7
	 yqZ0xWak/fIkXEOyB6gRY5rGuGRQ5TLsTegnCP8TDEfKKTnh53giHccD7xpDDwiuJN
	 d9Gl+8pmIEX0XK/BhZVKydDoCW/F0v/RDXwru82u7li3sNEwIrI7Q/JtwZFKZ2bwOR
	 9V0A27GFjQHZWDgxwC67oOHBViFIQEwDuc5uEfouHlmTxyWp4O77QDgVHOkl9hOmT1
	 lI4iGuOg6dGAZ6+KNIxJX6VKgoDWMHzanBAAqS9bEnt/fc45Qldv/ycKd0mCiicnmg
	 ouqqGndZKQbcA==
Message-ID: <sashiko-outbox-259121@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] arm64: kexec_file: support zstd zboot images
To: "Mukesh Pilaniya" <mpilaniy@redhat.com>, "Catalin Marinas" <catalin.marinas@arm.com>, "Will
 Deacon" <will@kernel.org>, "Mark Rutland" <mark.rutland@arm.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Baoquan He" <baoquan.he@linux.dev>, "Mike
 Rapoport" <rppt@kernel.org>, "Pasha Tatashin" <tatashin@kernel.org>, "Pratyush
 Yadav" <pratyush@kernel.org>, "Nick Terrell" <terrelln@fb.com>, "David
 Sterba" <dsterba@suse.com>
Cc: kexec@lists.infradead.org
In-Reply-To: <20261209-zboot-loader-v1-3-a2965470b6f1@redhat.com>
References: <20261209-zboot-loader-v1-0-a2965470b6f1@redhat.com>
 <20261209-zboot-loader-v1-3-a2965470b6f1@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 16:00:57 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] arm64: kexec_file: wrong zstd zboot size discovery and frame
  truncation
--

commit 6ec0ed54cf071b6bdf7879a5ffa76375af9069dc
Author: Mukesh Pilaniya <mpilaniy@redhat.com>

arm64: kexec_file: support zstd zboot images

This commit extends the arm64 kexec_file zboot loader to recognize zstd
payloads and decompress them using the in-kernel zstd decompressor.

> diff --git a/arch/arm64/kernel/kexec_zboot.c b/arch/arm64/kernel/kexec_zb=
oot.c
> index 1d06b14d52c0d..ec3e7ef5c2a92 100644
> --- a/arch/arm64/kernel/kexec_zboot.c
> +++ b/arch/arm64/kernel/kexec_zboot.c

[ ... ]

> @@ -159,6 +179,35 @@ static int zboot_gunzip(const u8 *in, unsigned long =
in_len,
>  	return 0;
>  }
> =20
> +/* Decompress one zstd frame; the trailing le32 size is not part of the =
frame. */
> +static int zboot_unzstd(const u8 *in, unsigned long in_len,
> +			void *out, unsigned long out_len)
> +{
> +	zstd_dctx *dctx;
> +	void *workspace;
> +	size_t wslen, rc;
> +	int ret =3D -EIO;
> +
> +	if (in_len <=3D ZBOOT_ZSTD_SIZE_LEN)
> +		return -EINVAL;
> +	in_len -=3D ZBOOT_ZSTD_SIZE_LEN;
> +
> +	wslen =3D zstd_dctx_workspace_bound();
> +	workspace =3D vmalloc(wslen);
> +	if (!workspace)
> +		return -ENOMEM;
> +
> +	dctx =3D zstd_init_dctx(workspace, wslen);
> +	if (dctx) {
> +		rc =3D zstd_decompress_dctx(dctx, out, out_len, in, in_len);
> +		if (!zstd_is_error(rc) && rc =3D=3D out_len)
> +			ret =3D 0;
> +	}
> +
> +	vfree(workspace);
> +	return ret;
> +}
> +
>  static void *zboot_load(struct kimage *image,
>  			char *kernel, unsigned long kernel_len,
>  			char *initrd, unsigned long initrd_len,
> @@ -167,15 +216,16 @@ static void *zboot_load(struct kimage *image,
>  	struct arm64_zboot_loader_data *ldata;
>  	const u8 *payload;
>  	unsigned long payload_len;
> +	enum zboot_comp comp;
>  	void *image_buf, *ret;
>  	u32 isize;
>  	int rc;
> =20
> -	rc =3D zboot_parse(kernel, kernel_len, &payload, &payload_len);
> +	rc =3D zboot_parse(kernel, kernel_len, &payload, &payload_len, &comp);
>  	if (rc)
>  		return ERR_PTR(rc);
> =20
> -	/* The gzip trailer's last 4 bytes hold the uncompressed size. */
> +	/* Uncompressed size: payload's last 4 bytes (gzip ISIZE or zstd). */
>  	isize =3D get_unaligned_le32(payload + payload_len - 4);

[Severity: High]
Does a zstd zboot payload actually include a 4-byte trailing uncompressed
size inside payload_size?

Since commit 9bb15b6bedd5 ("efi/zboot: Use ZSTD frame header for
uncompressed payload size"), zboot builds zstd payloads with cmd_zstd22
(--stream-size) and no appended size word, and efi_zboot_decompress_init()
in drivers/firmware/efi/libstub/zboot-decompress-zstd.c reads
header.frameContentSize via zstd_get_frame_header().  Even on older images
built with zstd22_with_size, zboot-header.S subtracted 4 from payload_size,
so the trailing le32 sat after the payload rather than inside it.

As written, zboot_load() interprets the last 4 bytes of the compressed zstd
frame as isize (causing -EINVAL or a bogus vmalloc() up to 1 GiB), and
zboot_unzstd() then truncates 4 bytes off the valid zstd frame via
in_len -=3D ZBOOT_ZSTD_SIZE_LEN, guaranteeing decompression failure (-EIO) =
on
every real zstd zboot image.

For zstd payloads, zboot_load() should obtain the uncompressed size via
zstd_get_frame_header() (falling back to the le32 at payload + payload_len
if older images are to be supported), and zboot_unzstd() should pass
payload_len unmodified to zstd_decompress_dctx().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-zboot-load=
er-v1-0-a2965470b6f1@redhat.com?part=3D3

