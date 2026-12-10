Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 510BD606A31A
	for <kexec@archiver.kernel.org>; Thu, 10 Dec 2026 13:17:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1OfupkA0;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UDtT6S3y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8dkogVeBnD+/gO0LXkYOvt9XrT2UDwawXp07GeoXZHg=; b=1OfupkA0PWF9l1
	0QXsKORbWJ2uDaScfnPzJvLdzr0PT81mUohApU3qoo1yo4zJQtHFkjpAltsSn+rJ6lvN0rYFq1Hle
	z1+tPk+I3N3rwwc0ddHF741Dd5pj/Pdw/a0Vr0iCU/6uyVSkknu8nMW+xbhtycvU8bTwUDmtAoA1t
	2PyKwPTzYYQnyVQgI7nMxXg58cwHWw6uQZxtMX0jKZMbK28jqQ1W94h3odEZQ++HqhKm3QSvw2IlX
	2ywHNbsxwA8SFtS9SOsJAEfzpCmH4mQu6kHlIIMTp7uas2ErEvGGyEvbVU2Reja8xOrSge/SDTmu9
	zgUxFJx6bcWsWOvcEc3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbe17-0000000FDYS-0FDN;
	Thu, 10 Dec 2026 13:17:01 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbe15-0000000FDY1-2D8I
	for kexec@lists.infradead.org;
	Thu, 10 Dec 2026 13:16:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 48DC2449BB;
	Thu, 10 Dec 2026 13:16:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F4F81F00A06;
	Thu, 10 Dec 2026 13:16:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796908619;
	bh=8dkogVeBnD+/gO0LXkYOvt9XrT2UDwawXp07GeoXZHg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UDtT6S3y1GcMOjl+IkUsP0H2DawA8TRs7aN08AnGaCfVIzMKulzNtzWIYY9Xruq4F
	 U40rSY40p0i9vrOH3xi4SvMSHoUrwrHqFVYc9TVk80f7Cuprsek/dZVnHsWvjZff4l
	 f1OvUEujpzCTV9EboUWTr+u2yJ1uWz1Cwy9b83FCuAHQn+DmRra7Fv7MPk0R99oCAK
	 PxWfbPnPm03axxHVjshoQY34FdXdzqCaz4UPF8xjCp/RoHJFmzrPiWeHhT7dMk4sW1
	 LKOAxMYXmuBbpqPvynjA7BveQbpq8C4fY8vzj6SjehHrSOZkqoPL/fsN9JXYQxChgz
	 pdkXh3B1DZegA==
Message-ID: <sashiko-outbox-261131@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] arm64: kexec_file: add EFI zboot image loader
To: "Mukesh Pilaniya" <mpilaniy@redhat.com>, "Catalin Marinas" <catalin.marinas@arm.com>, "Will
 Deacon" <will@kernel.org>, "Mark Rutland" <mark.rutland@arm.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Baoquan He" <baoquan.he@linux.dev>, "Mike
 Rapoport" <rppt@kernel.org>, "Pasha Tatashin" <tatashin@kernel.org>, "Pratyush
 Yadav" <pratyush@kernel.org>, "Nick Terrell" <terrelln@fb.com>, "David
 Sterba" <dsterba@suse.com>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>
Cc: kexec@lists.infradead.org
In-Reply-To: <20261210-zboot-loader-v2-1-e1a0fffacd19@redhat.com>
References: <20261210-zboot-loader-v2-0-e1a0fffacd19@redhat.com>
 <20261210-zboot-loader-v2-1-e1a0fffacd19@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 13:16:58 +0000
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
- [Medium] arm64: kexec_file: zboot_load() mischecks image_size and
  PAGE_SIZE wrap
--

commit d6fb324572bc84a787c6dc6a9b78ff93217a819d
Author: Mukesh Pilaniya <mpilaniy@redhat.com>

arm64: kexec_file: add EFI zboot image loader

This commit adds a kexec_file_load() loader for EFI zboot images on arm64
that verifies the PE signature, inflates the gzip payload, and passes the
decompressed Image to the existing arm64 Image loader.

> diff --git a/arch/arm64/kernel/kexec_zboot.c b/arch/arm64/kernel/kexec_zb=
oot.c
> new file mode 100644
> index 0000000000000..0fc743b2d7818
> --- /dev/null
> +++ b/arch/arm64/kernel/kexec_zboot.c

[ ... ]

> +static void *zboot_load(struct kimage *image,
> +			char *kernel, unsigned long kernel_len,
> +			char *initrd, unsigned long initrd_len,
> +			char *cmdline, unsigned long cmdline_len)
> +{

[ ... ]

> +	h =3D image_buf;
> +	if (check_add_overflow(le64_to_cpu(h->image_size),
> +			       le64_to_cpu(h->text_offset), &memsz) ||
> +	    memsz < isize) {
> +		pr_err("Image header does not cover the decompressed payload\n");
> +		rc =3D -EINVAL;
> +		goto err_free_buf;
> +	}

[Severity: Medium]
Should this compare h->image_size against isize instead of memsz?

image_load() adds text_offset only to reserve the leading gap before
kexec_add_buffer(), then subtracts it back out of kernel_segment->memsz.
If isize exceeds h->image_size by less than PAGE_SIZE, PAGE_SIZE alignment
in kexec_add_buffer() lets it pass sanity_check_segment_list() too.

Also, check_add_overflow() allows memsz values in
[ULONG_MAX - PAGE_SIZE + 2, ULONG_MAX], which wrap to 0 in kexec_add_buffer=
()
on ALIGN(kbuf->memsz, PAGE_SIZE).  If load_other_segments() fails,
image_load() then retries forever while holding __kexec_lock.

Checking le64_to_cpu(h->image_size) < isize and rejecting
memsz > ULONG_MAX - PAGE_SIZE + 1 avoids both problems.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-zboot-load=
er-v2-0-e1a0fffacd19@redhat.com?part=3D1

