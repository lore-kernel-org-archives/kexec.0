Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE92B606A682
	for <kexec@archiver.kernel.org>; Thu, 10 Dec 2026 13:10:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gNv6dS7B;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pt7NwMCr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EcUZCuCsBDWOJbreEvZ8b60WOJhNlkgnyn+yJLDjrFI=; b=gNv6dS7Bcu97sh
	foDAmeVsQSALnIanMkrIo+Ks4OU9blX6uX2w277iggSxVfBQdaSICJ9MBV5KL2606a6mCRUYP94AT
	glBHQ99rzD3265rYIE04K8ceBSpdP5sxyGBZA1+qgQKRJwO5jtDuwMb0G7rfkfZUUU3rW0NY3Vy+I
	6wm92z51fTcpgdMzl+yBPFtMvMNihXPqj1JVp8ZJ3Kk8ccvA2jeTbJCMJBwb00xT56ItFuFE+UWMz
	HAbGLMd7/THwYSX1h0ZXgZvpAOdtAMfl7ySgdxoc2yd34t9Es/HHJ2JFcHoakPERzIs46lqKeQ9jW
	7d7UWMbIm7bgttuXAfyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdv3-0000000FCLq-1XLY;
	Thu, 10 Dec 2026 13:10:45 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdv1-0000000FCKn-1M2i
	for kexec@lists.infradead.org;
	Thu, 10 Dec 2026 13:10:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C55BC400A6;
	Thu, 10 Dec 2026 13:10:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 158B71F00A06;
	Thu, 10 Dec 2026 13:10:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796908242;
	bh=EcUZCuCsBDWOJbreEvZ8b60WOJhNlkgnyn+yJLDjrFI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Pt7NwMCrCE/SWXWYne6MbxZ3XDUED1IkiwziJLxs916syaDYBBJCRhDgpEDZ3G45h
	 6LqAfL78aXNg82p9GAyC1lrG2cJ/Iac5EsWsxM8DuTWXobnBQ1q71DCcBa4+6vxn5M
	 B58dP5LLebyRBi5PeFxcQ9zBMIu/qPh622S42effgu1iIMY2YudIKMycMEXHqfI+sq
	 6dcwQWAwsgbeAglExuxeRNj5u7ipjaRdzCwMx3NKaQ9syZ5ZGQj5jK6sbCu3qYGDGV
	 kJUEK/owuS09fj4XJvkgyxyXF82Nh/5VzB9nttGaNfmUpQHYIu7fdOLea6zV3kpMEy
	 0nP5n2DxSsLxA==
Message-ID: <sashiko-outbox-261121@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] arm64: kexec_file: support zstd zboot images
To: "Mukesh Pilaniya" <mpilaniy@redhat.com>, "Catalin Marinas" <catalin.marinas@arm.com>, "Will
 Deacon" <will@kernel.org>, "Mark Rutland" <mark.rutland@arm.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Baoquan He" <baoquan.he@linux.dev>, "Mike
 Rapoport" <rppt@kernel.org>, "Pasha Tatashin" <tatashin@kernel.org>, "Pratyush
 Yadav" <pratyush@kernel.org>, "Nick Terrell" <terrelln@fb.com>, "David
 Sterba" <dsterba@suse.com>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>
Cc: kexec@lists.infradead.org
In-Reply-To: <20261210-zboot-loader-v2-3-e1a0fffacd19@redhat.com>
References: <20261210-zboot-loader-v2-0-e1a0fffacd19@redhat.com>
 <20261210-zboot-loader-v2-3-e1a0fffacd19@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 13:10:41 +0000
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
- [Medium] arm64/kexec: zboot_parse() rejects legacy zstd22
  compression_type header
- [Medium] arm64/kexec: zboot_zstd_isize() mishandles invalid, empty,
  skippable frames
--

commit 1b60790e6e57ff89b8ed1df0dce7d6c9f997a857
Author: Mukesh Pilaniya <mpilaniy@redhat.com>

arm64: kexec_file: support zstd zboot images

This commit extends the arm64 kexec_file EFI zboot loader to accept
zstd-compressed payloads in addition to gzip, using the in-kernel zstd
decompressor and falling back to the trailing le32 uncompressed size for
older images.

> diff --git a/arch/arm64/kernel/kexec_zboot.c b/arch/arm64/kernel/kexec_zb=
oot.c
> index 0fc743b2d7818..51383c5b0f474 100644
> --- a/arch/arm64/kernel/kexec_zboot.c
> +++ b/arch/arm64/kernel/kexec_zboot.c

[ ... ]

> @@ -73,27 +82,35 @@ static int zboot_parse(const char *buf, unsigned long=
 len,
>  	    le32_to_cpu(h->pe_header_offset) >=3D len)
>  		return -ENOEXEC;
> =20
> -	if (strncmp(h->compression_type, "gzip", sizeof(h->compression_type)))
> +	if (!strncmp(h->compression_type, "gzip", sizeof(h->compression_type)))
> +		c =3D ZBOOT_COMP_GZIP;
> +	else if (!strncmp(h->compression_type, "zstd", sizeof(h->compression_ty=
pe)))
> +		c =3D ZBOOT_COMP_ZSTD;
> +	else
>  		return -ENOEXEC;

[Severity: Medium]
Should zboot_parse() also accept "zstd22" for older zstd zboot images?

Before commit 0b2c29fb68f8 ("efi/zboot: Limit compression options to GZIP
and ZSTD"), drivers/firmware/efi/libstub/Makefile.zboot recorded "zstd22"
in compression_type.

Because strncmp() compares through the NUL terminator of "zstd",
zboot_probe() and zboot_load() reject those older images (such as 6.1, 6.6,
and 6.12 LTS kernels) with -ENOEXEC, even though zboot_zstd_isize()
supports their trailing-size layout.

[ ... ]

> +static int zboot_zstd_isize(const u8 *payload, unsigned long payload_len,
> +			    const u8 *buf_end, u32 *isize)
> +{
> +	zstd_frame_header hdr;
> +	size_t rc;
> +
> +	rc =3D zstd_get_frame_header(&hdr, payload, payload_len);
> +	if (rc =3D=3D 0 && hdr.frameContentSize !=3D 0 &&
> +	    hdr.frameContentSize !=3D ZSTD_CONTENTSIZE_UNKNOWN) {
> +		if (hdr.frameContentSize > ZBOOT_MAX_IMAGE_SIZE)
> +			return -EINVAL;
> +		*isize =3D hdr.frameContentSize;
> +		return 0;
> +	}
> +
> +	if (buf_end - payload < payload_len + sizeof(*isize))
> +		return -EINVAL;
> +
> +	*isize =3D get_unaligned_le32(payload + payload_len);
> +	return 0;
> +}

[Severity: Medium]
Does zboot_zstd_isize() fall through to reading unrelated bytes past the
payload when zstd_get_frame_header() fails?

When rc !=3D 0 (for example on a corrupt or non-zstd payload), the function
does not return -EINVAL and instead reads four bytes at
payload + payload_len, which zboot_load() passes to vmalloc() (up to 1 GiB)
before zboot_unzstd() fails with -EIO or -ENOMEM.

An explicit empty frame (hdr.frameContentSize =3D=3D 0) is also treated like
ZSTD_CONTENTSIZE_UNKNOWN and falls through to the trailing-word read.

In addition, zstd_get_frame_header() returns 0 for skippable frames with
hdr.frameType =3D=3D ZSTD_skippableFrame and hdr.frameContentSize set to the
skippable frame's data length, allowing an 8-byte payload to trigger up to
a 1 GiB vmalloc().

Returning -EINVAL when rc !=3D 0 or hdr.frameType !=3D ZSTD_frame, and only
falling back to the trailing le32 when hdr.frameContentSize =3D=3D
ZSTD_CONTENTSIZE_UNKNOWN, would reject these malformed payloads up front.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-zboot-load=
er-v2-0-e1a0fffacd19@redhat.com?part=3D3

