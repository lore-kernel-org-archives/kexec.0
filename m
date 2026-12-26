Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9141606A31A
	for <kexec@archiver.kernel.org>; Sat, 26 Dec 2026 11:05:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Xi7zAIhL;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G3xKYJC3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bEmpvzmrAO6unmsG5/QGZM2JkTcYrPrf4xwvo2l/1fc=; b=Xi7zAIhLCK+FkV
	ajXbIuy3VRh8OOB/rMMMg1ljHZccoLjP8NZhPQlMEjlCc1fePcDnHqZrRL+EdTUR2rFIe3vxbYyNa
	Z+5GHjUnZ6WvRFV2MjfTb5/sHvAhhcaqqWWzqo/McPXSwQd4WDOrCywmwSNjuHpkXsIAJBHzx16e5
	EC/NiMOG776+FRApAnPk5SdZ1UKlh/Aym9Z0NTGjYjTz+DzBLXATDbVg6Ytg9uhS//Jijxf+beK5n
	Q/R9ZPuGgeD+wY3xm5JUcXUwE7eFAwktTBDVV5pDSoSAiPt8isPQSSDMJ5ny91eNx6re/Hc12VQHy
	Kt8vvRKDQigf6CoQHl2Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhPar-0000000HLvK-2BlP;
	Sat, 26 Dec 2026 11:05:45 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhPaq-0000000HLv8-1jUv
	for kexec@lists.infradead.org;
	Sat, 26 Dec 2026 11:05:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B5C1541A16;
	Sat, 26 Dec 2026 11:05:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01D701F000D9;
	Sat, 26 Dec 2026 11:05:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798283143;
	bh=bEmpvzmrAO6unmsG5/QGZM2JkTcYrPrf4xwvo2l/1fc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=G3xKYJC3YHpPyVqixGhAjmzX+m2suiO249/VJMj4BzZJ3kJMSB882c4F+Fw9d38J5
	 S05TR2kG8ZRktXQd9iMWwlmznZg6sV6VciTqliYn45zFCIsy4WFKNJkCf1PLkRjlpi
	 dnJnWUAKeRH7ZmnatoKc6BdqRlBJYvoXU1q8OjemWYcOLZkGnOrDIMeA2vhoAm7+52
	 prBPGmEt40PvT1bH7gxgKHEC3/CVG2i+ag1r+MJTCjtVWCQM03JC3M3mNTbrsOL7P+
	 gPVk9rA2v4DYog3fpKT2OdQvIgHzrLPJTGT2SywbtjusO54cbBNgh1FL9eO89D9yEQ
	 nHd4fJnoaJyVw==
Message-ID: <sashiko-outbox-288834@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/3] arm64: kexec_file: add EFI zboot image loader
To: "Mukesh Pilaniya" <mpilaniy@redhat.com>, "Catalin Marinas" <catalin.marinas@arm.com>, "Will
 Deacon" <will@kernel.org>, "Mark Rutland" <mark.rutland@arm.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Baoquan He" <baoquan.he@linux.dev>, "Mike
 Rapoport" <rppt@kernel.org>, "Pasha Tatashin" <tatashin@kernel.org>, "Pratyush
 Yadav" <pratyush@kernel.org>, "Nick Terrell" <terrelln@fb.com>, "David
 Sterba" <dsterba@suse.com>, "Chris Down" <chris@chrisdown.name>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>
Cc: kexec@lists.infradead.org
In-Reply-To: <20261226-zboot-loader-v5-1-7e98991a91d1@redhat.com>
References: <20261226-zboot-loader-v5-0-7e98991a91d1@redhat.com>
 <20261226-zboot-loader-v5-1-7e98991a91d1@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 11:05:42 +0000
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
- [Low] kexec: KEXEC_ZBOOT lacks Kconfig prompt and ARCH_SUPPORTS
  dependency
--

commit c04c9b0619bee5beea0237d002ecb9e5eb0c078d
Author: Mukesh Pilaniya <mpilaniy@redhat.com>

arm64: kexec_file: add EFI zboot image loader

This commit adds an EFI zboot image loader for arm64 kexec_file_load(),
gated by a new CONFIG_KEXEC_ZBOOT option, that verifies the PE signature,
decompresses the gzip payload, and delegates loading to the existing Image
loader.

> diff --git a/kernel/Kconfig.kexec b/kernel/Kconfig.kexec
> index b7e29e4d4ad07..7c88bfb63e92a 100644
> --- a/kernel/Kconfig.kexec
> +++ b/kernel/Kconfig.kexec
> @@ -120,6 +120,20 @@ config KEXEC_BZIMAGE_VERIFY_SIG
>  	help
>  	  Enable bzImage signature verification support.
> =20
> +config ARCH_SUPPORTS_KEXEC_ZBOOT
> +	bool
> +
> +config KEXEC_ZBOOT
> +	bool
> +	default y if ARCH_SUPPORTS_KEXEC_ZBOOT
> +	depends on KEXEC_FILE
> +	select CRC32
> +	select ZLIB_INFLATE
> +	help
> +	  Enable loading EFI zboot images with kexec_file_load(). The
> +	  signature is verified over the whole PE/COFF wrapper and the
> +	  compressed Image it contains is decompressed in the kernel.

[Severity: Low]
Should KEXEC_ZBOOT have a bool prompt string and depend on
ARCH_SUPPORTS_KEXEC_ZBOOT?

Without a prompt string, Kconfig ignores attempts to disable
CONFIG_KEXEC_ZBOOT in .config and never shows its help text.  On arm64
with CONFIG_KEXEC_FILE=3Dy, this unconditionally pulls kexec_zboot.o, CRC32,
and ZLIB_INFLATE into vmlinux even on non-EFI builds.

Unlike the other ARCH_SUPPORTS_KEXEC_* options in kernel/Kconfig.kexec,
KEXEC_ZBOOT also omits depends on ARCH_SUPPORTS_KEXEC_ZBOOT.  Adding a
bool prompt with depends on ARCH_SUPPORTS_KEXEC_ZBOOT and default y would
make it user-configurable and expose its help text.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-zboot-load=
er-v5-0-7e98991a91d1@redhat.com?part=3D1

