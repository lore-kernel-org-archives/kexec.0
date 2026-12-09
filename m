Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6892606A334
	for <kexec@archiver.kernel.org>; Wed,  9 Dec 2026 16:05:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZgTzPVPq;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LV96NyPq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xsehdgKGKu0FOYwFrc4VZk+1OLEm6Gl1JeUmfZU8j/Y=; b=ZgTzPVPqJb/CHy
	YuJg5gSnrEW98wFF80XAAPy7lK85x5tB1hPMfX4MxTyl5SRcNIdht0XQTMHxReRkaIdkAZsBqmuL0
	SA9A3+0p5I8BpDr8FrRN8rYhYr5xHMF+AUouSfnqaPYCImbyVJ0Hx4g2Z73u8hlwUo3EMPYr2Hxdo
	z5l46ufTqRAAmKDy1QVaGLJ9r8Q4LB1L34WkWZDf4f8plsPJXo+lwLPC4MOz4qVtZdNcm6SicwdjY
	n0LGCkPN6t2ClfgEGwT0h5YGSde1ExMk1VYFsjVTXL3+mzK9/HsiPOZ/w2XGlTQbFYHfPRAVGBYoS
	7SHQdmUah6uoFroq8Tow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKAl-0000000CZyb-0udF;
	Wed, 09 Dec 2026 16:05:39 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKAj-0000000CZyH-3opQ
	for kexec@lists.infradead.org;
	Wed, 09 Dec 2026 16:05:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7AE9943708;
	Wed,  9 Dec 2026 16:05:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D92AF1F0092B;
	Wed,  9 Dec 2026 16:05:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796832337;
	bh=xsehdgKGKu0FOYwFrc4VZk+1OLEm6Gl1JeUmfZU8j/Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LV96NyPqCyKmf/IHbpaa+lUnRSl2bRF6/UGtXXgkCGhIw4md+TZVZva2pHDMbj30w
	 9IE2E7UlsyS8gg+az/wI9T0W5O4YNT0DPatzW6PfQ36nmL34ipfl0DaAnGk8/eS9yM
	 FDRhvQzdvlxmy+FVqaihTvTNYFCNXhZXaf8ARzDYUDD9/EH5RR4ta1pNLV0fRegjCF
	 PEnIPnydXAezD7mmJat/UkFZXlousGqzA3Pk8K3vPHxvYgd6pgkMH9C5AKeHKVArLz
	 BnmR6KNxHMLCGjb8zrGtiqIqMpaXHZ25HPVR+WA3VAfIHJBF5Ma2bWwDnh79/iAJpJ
	 0jUSvIU9GHfhQ==
Message-ID: <sashiko-outbox-259135@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] arm64: kexec_file: add EFI zboot image loader
To: "Mukesh Pilaniya" <mpilaniy@redhat.com>, "Catalin Marinas" <catalin.marinas@arm.com>, "Will
 Deacon" <will@kernel.org>, "Mark Rutland" <mark.rutland@arm.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Baoquan He" <baoquan.he@linux.dev>, "Mike
 Rapoport" <rppt@kernel.org>, "Pasha Tatashin" <tatashin@kernel.org>, "Pratyush
 Yadav" <pratyush@kernel.org>, "Nick Terrell" <terrelln@fb.com>, "David
 Sterba" <dsterba@suse.com>
Cc: kexec@lists.infradead.org
In-Reply-To: <20261209-zboot-loader-v1-1-a2965470b6f1@redhat.com>
References: <20261209-zboot-loader-v1-0-a2965470b6f1@redhat.com>
 <20261209-zboot-loader-v1-1-a2965470b6f1@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 16:05:36 +0000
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
- [Low] kexec: ARCH_SUPPORTS_KEXEC_ZBOOT missing from
  kernel/Kconfig.kexec
--

commit ba532fb5b5569294adaf635edd19252e6d427b52
Author: Mukesh Pilaniya <mpilaniy@redhat.com>

arm64: kexec_file: add EFI zboot image loader

This commit adds a kexec_file_load() loader on arm64 for EFI zboot
images, verifying the PE signature, decompressing the embedded gzip
payload, and passing the resulting bare Image to the existing arm64
Image loader.

> diff --git a/arch/arm64/Kconfig b/arch/arm64/Kconfig
> index f28c54007cf9f..3322b3d6438d2 100644
> --- a/arch/arm64/Kconfig
> +++ b/arch/arm64/Kconfig
> @@ -1784,6 +1784,9 @@ config ARCH_SELECTS_KEXEC_FILE
>  	depends on KEXEC_FILE
>  	select HAVE_IMA_KEXEC_OF if IMA
> =20
> +config ARCH_SUPPORTS_KEXEC_ZBOOT
> +	def_bool y
> +
>  config TRANS_TABLE
>  	def_bool y
>  	depends on HIBERNATION || KEXEC_CORE

[ ... ]

> diff --git a/kernel/Kconfig.kexec b/kernel/Kconfig.kexec
> index b7e29e4d4ad07..5b08d6785ec45 100644
> --- a/kernel/Kconfig.kexec
> +++ b/kernel/Kconfig.kexec
> @@ -111,6 +111,21 @@ config KEXEC_IMAGE_VERIFY_SIG
>  config ARCH_SUPPORTS_KEXEC_BZIMAGE_VERIFY_SIG
>  	bool
> =20
> +config KEXEC_ZBOOT
> +	bool "Enable loading EFI zboot images with kexec_file_load() (ARM)"
> +	default y
> +	depends on ARCH_SUPPORTS_KEXEC_ZBOOT
> +	depends on KEXEC_FILE
> +	select CRC32
> +	select ZLIB_INFLATE
> +	help
> +	  Let kexec_file_load() accept an EFI zboot image (vmlinuz.efi): the
> +	  PE/COFF wrapper around a gzip-compressed Image that distributions sign
> +	  for Secure Boot. The signature is verified over the whole file and the
> +	  payload is decompressed in the kernel, so the signed kernel image a
> +	  distribution ships can be kexec'ed, and used for kdump, without user
> +	  space first unwrapping an unsigned Image.
> +
>  config KEXEC_BZIMAGE_VERIFY_SIG
>  	bool "Enable bzImage signature verification support"
>  	depends on ARCH_SUPPORTS_KEXEC_BZIMAGE_VERIFY_SIG

[Severity: Low]
Should ARCH_SUPPORTS_KEXEC_ZBOOT be declared as a hidden bool in
kernel/Kconfig.kexec and selected under config ARM64 in
arch/arm64/Kconfig, rather than defined locally with def_bool y?

Every other ARCH_SUPPORTS_KEXEC_* and ARCH_SUPPORTS_CRASH_* option in
kernel/Kconfig.kexec follows that pattern.  Defining it only in
arch/arm64/Kconfig leaves it undefined on other architectures, so
EFI_ZBOOT users like riscv and loongarch cannot simply select it.

Also, inserting config KEXEC_ZBOOT here separates
ARCH_SUPPORTS_KEXEC_BZIMAGE_VERIFY_SIG from KEXEC_BZIMAGE_VERIFY_SIG.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-zboot-load=
er-v1-0-a2965470b6f1@redhat.com?part=3D1

