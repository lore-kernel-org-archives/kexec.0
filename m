Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0992A606A31D
	for <kexec@archiver.kernel.org>; Thu, 17 Dec 2026 14:39:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RIvwn9w6;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UVajJ3/1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TOC1WJywUxhCtid586p5AKjphQeRDWXyBFWlIFrbOqo=; b=RIvwn9w6XErRtU6DmfKpLQTM3M
	JtkXQa/FdpUSvpgLfozRE8zq6bOeGT8aUxN0bFctVGP2cZb5InS4gEVAT5/3NcaHw9Swk+nxygqFX
	FwYkTxfhec4EbdcSYTLCmewbeRjXDJ033avP1N1FimXfNxUji6zPPIzi5qDSMViCf6wkUp8WQoHPx
	GMZaPkCQyZxDNaswoh+h0/I3JF9/W4zYw5dQdeybx4ZPnMhCxms+JaBEm3UqiQPTlg9Zf0ccVseVC
	o8sElFavX6gcVidX8nI1scp9GdKjLTM1KVBeSPc8HM7hyzH8WkIu/tJomU5882fiMRcvYNTpgJd4c
	GmiAo2fg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCdc-0000000H67G-2tPK;
	Thu, 17 Dec 2026 14:39:20 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCdY-0000000H65R-2hjx;
	Thu, 17 Dec 2026 14:39:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B8A1E621B2;
	Thu, 17 Dec 2026 14:39:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5EF81F00936;
	Thu, 17 Dec 2026 14:39:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797518355;
	bh=TOC1WJywUxhCtid586p5AKjphQeRDWXyBFWlIFrbOqo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UVajJ3/1lhTiKhk9uCH4+j6X2dF92DvNEtk9nEBn2wOkwGOu+rm9kf+9KmWwyOfW/
	 G2AbyXkGyTHWVFTaQFLzqVWO0m5PUioDqP3Pg8nuwRUY04uq0pgDHtjr+W+XUYHnkQ
	 qteM1dLvLmeaP8elaRDiUUr4c6Bjcd0fgV7Hn8BY2otpinaSQtoh2y/gbSpnGduTM4
	 JGNf60Zws5phw3poepK+ySedxQmbdQGCoJJP3Psnq1hUjEzajMKELMfLDJ31pENsvh
	 z0/iJztvWiG0/FaMpVvNkJr59Do9x7L+7dTjserjROGpfii1mMpLOIUc6bOUIF9Iw7
	 4JTTO1qUrvAew==
Date: Thu, 17 Dec 2026 16:39:06 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Mukesh Pilaniya <mpilaniy@redhat.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>,
	Pasha Tatashin <tatashin@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>,
	Chris Down <chris@chrisdown.name>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	kexec@lists.infradead.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH v3 1/3] arm64: kexec_file: add EFI zboot image loader
Message-ID: <ayP0Ch9YPwchStvI@kernel.org>
References: <20261217-zboot-loader-v3-0-3937e270e58a@redhat.com>
 <20261217-zboot-loader-v3-1-3937e270e58a@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217-zboot-loader-v3-1-3937e270e58a@redhat.com>
X-BeenThere: kexec@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kexec.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kexec/>
List-Post: <mailto:kexec@lists.infradead.org>
List-Help: <mailto:kexec-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kexec>,
 <mailto:kexec-request@lists.infradead.org?subject=subscribe>
Sender: "kexec" <kexec-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mukesh,

On Thu, Dec 17, 2026 at 06:25:22PM +0530, Mukesh Pilaniya wrote:
> On arm64 with CONFIG_EFI_ZBOOT the installed vmlinuz is an EFI zboot
> image: a signed PE/COFF wrapper around a gzip-compressed bare Image.
> kexec_file_load() only has a loader for the bare Image, so it rejects a
> zboot file at probe with -ENOEXEC; under Secure Boot, where it is the
> only interface that verifies the signature, this leaves kdump without a
> crash kernel.
> 
> Add a kexec_file loader for zboot, enabled by the new CONFIG_KEXEC_ZBOOT
> option: verify the PE signature over the whole file, decompress the gzip
> payload in the kernel, and load the resulting Image through the existing
> Image loader.
> 
> Signed-off-by: Mukesh Pilaniya <mpilaniy@redhat.com>
> ---
>  arch/arm64/Kconfig              |   1 +
>  arch/arm64/kernel/Makefile      |   1 +
>  arch/arm64/kernel/kexec_zboot.c | 271 ++++++++++++++++++++++++++++++++++++++++
>  kernel/Kconfig.kexec            |  10 ++
>  4 files changed, 283 insertions(+)
>
> diff --git a/kernel/Kconfig.kexec b/kernel/Kconfig.kexec
> index b7e29e4d4ad0..46cc056acd8f 100644
> --- a/kernel/Kconfig.kexec
> +++ b/kernel/Kconfig.kexec
> @@ -120,6 +120,16 @@ config KEXEC_BZIMAGE_VERIFY_SIG
>  	help
>  	  Enable bzImage signature verification support.
>  
> +config ARCH_SUPPORTS_KEXEC_ZBOOT
> +	bool
> +
> +config KEXEC_ZBOOT
> +	bool
> +	default y if ARCH_SUPPORTS_KEXEC_ZBOOT
> +	depends on KEXEC_FILE
> +	select CRC32
> +	select ZLIB_INFLATE

A comment or a help section would be nice here even though it's not visible
to the users. Other than that

Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

> +
>  config ARCH_SUPPORTS_KEXEC_JUMP
>  	bool

-- 
Sincerely yours,
Mike.

