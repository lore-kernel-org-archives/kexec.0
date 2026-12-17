Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDCD6606A31D
	for <kexec@archiver.kernel.org>; Thu, 17 Dec 2026 13:06:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IhoY/Cjt;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AwJF3tmi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5cjDdSrlG5F/84iL1LkrtxmPpg4QeKE2EHvBj1CLsX4=; b=IhoY/CjtTnSTRy
	QnD4GJkDhxi3/uLK6Kx80nvznkZikZ90t5eG9tUQIZwlCsyzR/yEMxLr8H6WQKg9wSy+IoMdS260e
	D+x+PDLe/tKkrlEsTEHJRH52h5kgHgyv08CbQ8OOV8mkoodo8KWidVZIwnl/2Qo0REDqe6gFC/nOR
	xImio6eL7veui5uW7U8O0uPWKX4k+a5p5xVgpq5BmjEIvE2A6GE+3nFydijLzJLxFQZXGrPam2rsR
	17QJZRC5Ukvag9UW9j82oVDopWSMFiW2nsC0/phYC7EBI6tElTtzpv6ANYAzHFsVUQnMlmRdEjlqd
	ug/llWI4viLC+wXfXCFA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBBN-0000000Gpxl-2BkM;
	Thu, 17 Dec 2026 13:06:05 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBBL-0000000Gpxa-3Mxf
	for kexec@lists.infradead.org;
	Thu, 17 Dec 2026 13:06:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8D27943E76;
	Thu, 17 Dec 2026 13:06:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7EF21F00936;
	Thu, 17 Dec 2026 13:06:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797512763;
	bh=5cjDdSrlG5F/84iL1LkrtxmPpg4QeKE2EHvBj1CLsX4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AwJF3tmiMYcKG58WVqhW1gtkfcd7qakQ0koIhLNrFymYR3E8OUUjxe8CF6C4DKFSC
	 9RqZTIeoo40ISi4GVZ+b2zXi4NQ3+ljV1lN2bYbYsilyPrdhzR8rCTl9YtIPiN23Qu
	 kbIbhU54TuWkugpaGTnc4boCh1uy66dwZMTG1avnVmRwdUyxjPabeFfWkOxeK64LD7
	 XYLXtW9abQjXu3f8ny43y0fLSTXgL0ORay6hPxvM/yzXIQxAPhsbzI/kUbotxPFItp
	 ASydvdJfnq1QJyw3CLAZiextHOj3g4Z0oJlQZe/IBVgo9DwlyhUwWphd99SzAtHNHH
	 HxILHBJiTdZkw==
Message-ID: <sashiko-outbox-275291@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/3] arm64: kexec_file: support zstd zboot images
To: "Mukesh Pilaniya" <mpilaniy@redhat.com>, "Catalin Marinas" <catalin.marinas@arm.com>, "Will
 Deacon" <will@kernel.org>, "Mark Rutland" <mark.rutland@arm.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Baoquan He" <baoquan.he@linux.dev>, "Mike
 Rapoport" <rppt@kernel.org>, "Pasha Tatashin" <tatashin@kernel.org>, "Pratyush
 Yadav" <pratyush@kernel.org>, "Nick Terrell" <terrelln@fb.com>, "David
 Sterba" <dsterba@suse.com>, "Chris Down" <chris@chrisdown.name>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>
Cc: kexec@lists.infradead.org
In-Reply-To: <20261217-zboot-loader-v3-3-3937e270e58a@redhat.com>
References: <20261217-zboot-loader-v3-0-3937e270e58a@redhat.com>
 <20261217-zboot-loader-v3-3-3937e270e58a@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 13:06:02 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: kexec_file: zboot_unzstd() accepts multi-frame and
  skippable zstd
--

commit b9b9f801f061de3d1a929ca4fe0458b60f096038
Author: Mukesh Pilaniya <mpilaniy@redhat.com>

arm64: kexec_file: support zstd zboot images

This commit adds zstd decompression support to the arm64 EFI zboot
kexec_file loader, recognizing both "zstd" and legacy "zstd22" payloads.

> diff --git a/arch/arm64/kernel/kexec_zboot.c b/arch/arm64/kernel/kexec_zb=
oot.c
> index e7b4315d45941..4fed1a51d35fa 100644
> --- a/arch/arm64/kernel/kexec_zboot.c
> +++ b/arch/arm64/kernel/kexec_zboot.c

[ ... ]

> @@ -164,6 +181,63 @@ static int zboot_gunzip(const u8 *in, unsigned long =
in_len,
>  	return 0;
>  }
> =20
> +/* Decompress one zstd frame; it carries its own integrity checksum. */
> +static int zboot_unzstd(const u8 *in, unsigned long in_len,
> +			void *out, unsigned long out_len)
> +{
> +	zstd_dctx *dctx;
> +	void *workspace;
> +	size_t wslen, rc;
> +	int ret =3D -EIO;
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
> +/*
> + * Older images (pre-9bb15b6bedd5) append the uncompressed size after the
> + * frame instead of recording it in the frame header.
> + */
> +static int zboot_zstd_isize(const u8 *payload, unsigned long payload_len,
> +			    const u8 *buf_end, u32 *isize)
> +{
> +	zstd_frame_header hdr;
> +	size_t rc;
> +
> +	rc =3D zstd_get_frame_header(&hdr, payload, payload_len);
> +	if (rc)
> +		return -EINVAL;
> +	/* hdr is only valid on success, and must be a plain frame. */
> +	if (hdr.frameType !=3D ZSTD_frame)
> +		return -EINVAL;

[Severity: Low]
Does zboot_unzstd() actually reject multi-frame payloads or trailing
skippable frames?

zboot_zstd_isize() only inspects the first frame header with
zstd_get_frame_header(), so checking hdr.frameType !=3D ZSTD_frame only
rejects payloads that begin with a skippable frame.  zstd_decompress_dctx()
then delegates to ZSTD_decompressMultiFrame(), which loops over the input
buffer, silently skips trailing skippable frames, and decompresses
concatenated frames.

A payload with a plain zstd frame followed by trailing skippable frames or
additional frames is therefore accepted, unlike zboot_gunzip() (which
rejects trailing data via strm.avail_in) and contrary to the commit message
and the comment above zboot_unzstd().  Checking that
zstd_find_frame_compressed_size() matches payload_len would restrict the
payload to a single plain zstd frame.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-zboot-load=
er-v3-0-3937e270e58a@redhat.com?part=3D3

