Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 874F3606A31D
	for <kexec@archiver.kernel.org>; Thu, 17 Dec 2026 13:51:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XQY9L6l/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=im48aCdj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CWNmkqUuI5/FykyP3fXQrhUeuyONTbWkf+WsrZiZB1w=; b=XQY9L6l/NbJyZxkqe5oeGrpQQT
	F1UQVwPn6QLtqz8simPgT7IiK1IWNu++CwR06/Rs6sEXaMxhSSPGmYC822J/YySpSZ99X/sHrcdos
	zYdx8xmTGIrFQbQB4yrqf/CN7Aus8tzpbnm2334LzQ6n1hC4+xnKH+lwE9AqqvRz1MR78BF2Y/t1a
	QsM+DQRktNQ11C3a/bqB9PKkTztSWJa0COvmo1cW2sbTGkfa4zmTP32OIVnKsyVQ36hDR51Av638i
	6BtXaYij7VkeXZXN0llTdDrjYYl/VHKXScPQRIZO14u7pW+ybtNvfPqlUI1OeseKRuD8Mry9B4cMP
	9K3KZteg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBtH-0000000GwHj-2kbx;
	Thu, 17 Dec 2026 13:51:27 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBtF-0000000GwHP-2IZg
	for kexec@lists.infradead.org;
	Thu, 17 Dec 2026 13:51:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 88CA761DC1;
	Thu, 17 Dec 2026 13:51:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B1121F01564;
	Thu, 17 Dec 2026 13:51:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797515484;
	bh=CWNmkqUuI5/FykyP3fXQrhUeuyONTbWkf+WsrZiZB1w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=im48aCdjA6LXlxI3XgCIJaLNgdAUYa1J9nV0yAQ/8/Xxfdcze3z78lBQPuceVzICo
	 3RSPXOuFLEq6bgtlKLUrmPP0xTurRzAzBrbnrPEmYZhqlYRz5vw7/ySsfOHmWMeIgK
	 MZG9X/xpMH1jJ71BRvPNcFH73u4umLr3flLV9jBOfk6+SDj0l3UUWEaYVb6sHdlhIw
	 WCw/MM47nzwEE+ozUZR3Um7+SjTcQXWWc7RMpf+Tmw7neCKERhrmNst7ODhb0P9Yd0
	 WL5hZeHfzzSUnJd06l9cZg12BDQM4a20IjYxG+fb8QdNBPMsZqI2GkRN2mjUvLnCbl
	 ahgABXnt5nBZA==
Date: Thu, 17 Dec 2026 15:51:16 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Jonathan Corbet <corbet@lwn.net>, Pasha Tatashin <tatashin@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Alexander Graf <graf@amazon.com>, linux-doc@vger.kernel.org,
	kexec@lists.infradead.org, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH] kho: docs: note that early allocations use memory
 without preservations
Message-ID: <ayPo1HVFBQRdjddz@kernel.org>
References: <c290893412df36aae1ce31d2abc0e9cbefaf0f1e.1796934988.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <c290893412df36aae1ce31d2abc0e9cbefaf0f1e.1796934988.git.chris@chrisdown.name>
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

Hi Chris,

On Thu, Dec 10, 2026 at 03:37:07PM -0500, Chris Down wrote:
> The boot memory regions section says that after kexec the new kernel
> only allocates from bootmem until the page allocator is up. That stopped
> being true with commit 14773e2aa4c5 ("kho: extend scratch"). Once
> kho_discover_noprsrv() has marked each 1 GiB block with no preserved
> memory MEMBLOCK_KHO_NOPRSRV, memblock allocates from those blocks as
> well as from bootmem. HugeTLB pages that memblock allocates at boot are
> kept out of bootmem altogether, and since commit fdd843f2be1a ("kho:
> exclude hugetlb memory from scratch size calculation") they are not
> counted when sizing it.

This is too wall-of-texty :)
 
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
> This is based on the liveupdate tree's next branch, since it needs
> 8bf088cb4aa5 ("kho: docs: update description of bootmem regions") from
> liveupdate-7.5, which mainline doesn't have yet.
> 
>  Documentation/core-api/kho/index.rst | 18 ++++++++++++++----
>  1 file changed, 14 insertions(+), 4 deletions(-)
> 
> diff --git a/Documentation/core-api/kho/index.rst b/Documentation/core-api/kho/index.rst
> index b09547e10ba2..92860ed1bdd2 100644
> --- a/Documentation/core-api/kho/index.rst
> +++ b/Documentation/core-api/kho/index.rst
> @@ -47,8 +47,8 @@ Boot Memory Regions
>  
>  To boot into kexec, we need to have a physically contiguous memory range that
>  contains no handed over memory. Kexec then places the target kernel and initrd
> -into that region. The new kernel exclusively uses this region for memory
> -allocations before during boot up to the initialization of the page allocator.
> +into that region. The new kernel uses this region for memory allocations
> +during boot up to the initialization of the page allocator.
>  
>  We guarantee that we always have such regions through the boot memory regions:
>  On first boot KHO allocates several physically contiguous memory regions. Since
> @@ -63,9 +63,19 @@ Regions that would be empty are not allocated. For example, there is no low
>  memory region when ``ARCH_LOW_ADDRESS_LIMIT`` covers all memory, and there is
>  no global region when ``CONFIG_NUMA`` is disabled.
>  
> +The boot memory regions are not the only memory that early allocations can use
> +after kexec. Right after ``setup_arch()``, the new kernel finds every 1 GiB
> +block that holds no preserved memory and marks it ``MEMBLOCK_KHO_NOPRSRV``.
> +From then on, memblock allocates from these blocks as well as from the boot
> +memory regions. HugeTLB pages that memblock allocates during boot only come from
> +these blocks and never from the boot memory regions, because they can be
> +preserved. Allocations made from ``setup_arch()``, such as the area reserved for
> +``cma=``, happen before this and can only use the boot memory regions.

I wouldn't mention setup_arch() here. Just distinguish "very early" vs "not
too early".

And HugeTLB part should be a separate paragraph IMHO.

> +
>  By default, the size of the boot memory regions is calculated based on the
> -amount of memory allocated during boot. The ``kho_bootmem`` kernel command line
> -option may be used to explicitly define the size of the boot memory regions.
> +amount of memory allocated during boot, not counting those HugeTLB pages. The

The free memory KHO finds is not necessarily for HugeTLB, it just happens
to be the largest and in some cases the only consumer.

> +``kho_bootmem`` kernel command line option may be used to explicitly define the
> +size of the boot memory regions.
>  
>  The boot memory regions are declared as CMA when the page allocator is
>  initialized so that their memory can be used during system lifetime. CMA gives
> 
> base-commit: f527cc23a314f16773b2d1f75cd57ef08d1f2f24
> -- 
> 2.56.1
> 

-- 
Sincerely yours,
Mike.

