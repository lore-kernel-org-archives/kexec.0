Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86146606A32F
	for <kexec@archiver.kernel.org>; Wed,  9 Dec 2026 02:12:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tJZMH/g5;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rL/OslcP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Pnz0Uzm7I6trT/hpNinlGUI/rnyv8x6XqRcFvq+UnzY=; b=tJZMH/g5mY2+qNE20ADqXSwuxt
	7isxDIXrM5DzIAfnF7aFRdbirg9cONFX+jk9cN3gwBJeMXBNu8pWUutDo4bfUuLjpd8TBXtt+dKng
	klgoRc7YT/0C+xRSBL1z641SOFKosk1xtc7mfXnPT2lKN3fc8rPJk0gF297+/SPFdFDIe5uhAb2s5
	jqor6JNdJ3JyuaHnLzNFLFAcApbgp6YERlcBOYSMm4cstQ29hdE7nbn0LQX4aNbHhH1k3jmmfQclA
	kRvCXWjNB97zr4f1wF+VoUOzph++CIcp79CLndr9qE0nnOo9ltSUmQ2r55xPwgkP2BmEavDAZZWWQ
	mCUAJ+Mg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb79z-0000000AiRu-3ovB;
	Wed, 09 Dec 2026 02:11:59 +0000
Received: from out-245.mta1.migadu.com ([2001:41d0:203:375::f5] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb79y-0000000AiRY-0FFY
	for kexec@lists.infradead.org;
	Wed, 09 Dec 2026 02:11:59 +0000
X-Envelope-To: kexec@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=NCdgK89cC/C2bUzXDsi8IxumAPuoUVw7fc4Is3ttwH4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796782315; v=1; x=1797387115;
 b=rL/OslcPXiQhXt/KriFtvk0N8D8w1YzMhSUpFa6Q9fNqnZez/85EqndsUHvScop/YP5ZgeCx
 GwECEE3Px7nx38jQ9Dws3riPdeV5QCJppGtIKMFhE40z6yJirUL8GuWXz90kJngzxX/XMLwKaAm
 etyXfZZGBtHir2rknR1BMOWg=
X-Envelope-To: kexec@lists.infradead.org
Received: by mta12.migadu.com with ESMTPS id 90cb6096d1921f42;
	Wed, 09 Dec 2026 02:11:55 +0000
X-Mizu-Trace-ID: 90cb6096d1921f42
X-Migadu-Flow: FLOW_OUT
Date: Wed, 9 Dec 2026 10:11:51 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Mike Rapoport <rppt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>, linux-doc@vger.kernel.org,
	kexec@lists.infradead.org, linux-kernel@vger.kernel.org,
	kernel-team@meta.com, sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/3] Documentation: kdump: Mention that the
 crashkernel offset must be aligned
Message-ID: <axi45_JXhFJUebL6@fedora>
References: <cover.1796764253.git.chris@chrisdown.name>
 <2eca4e934dd7aabb5f39e80e8f7b2b2f55e76572.1796764253.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <2eca4e934dd7aabb5f39e80e8f7b2b2f55e76572.1796764253.git.chris@chrisdown.name>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_181158_261875_F18142D5 
X-CRM114-Status: GOOD (  29.66  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/08/26 at 04:38pm, Chris Down wrote:
> kdump.rst says that if the start address in crashkernel=size@offset
> isn't aligned to the architecture's alignment, the space below the
> alignment point is wasted. That isn't quite true even for s390, which
> rounds the start address up, since the reservation then just starts at
> the next aligned address and the memory below it stays usable. But x86,
> arm64, riscv and loongarch pass the offset unchanged to
> reserve_crashkernel_generic(), which actually has different behaviour.
> It, instead, simply reserves nothing at all, which is quite different
> from what the docs say.
> 
> So, let's document the rules here to avoid confusion and a missing
> kdump when it's needed.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>  Documentation/admin-guide/kdump/kdump.rst       | 15 ++++++++++-----
>  Documentation/admin-guide/kernel-parameters.txt |  4 +++-
>  2 files changed, 13 insertions(+), 6 deletions(-)
> 
> diff --git a/Documentation/admin-guide/kdump/kdump.rst b/Documentation/admin-guide/kdump/kdump.rst
> index 7587caadbae1..b0c270ba66e6 100644
> --- a/Documentation/admin-guide/kdump/kdump.rst
> +++ b/Documentation/admin-guide/kdump/kdump.rst
> @@ -264,10 +264,14 @@ crashkernel syntax
>  
>           crashkernel=256M
>  
> -   If the start address is specified, note that the start address of the
> -   kernel will be aligned to a value (which is Arch dependent), so if the
> -   start address is not then any space below the alignment point will be
> -   wasted.
> +   If the start address is specified, it has to be aligned to a value which
> +   is arch dependent. For example, it is 1MiB on x86, and 2MiB on arm64,
> +   loongarch, and 64-bit riscv. If it is not aligned properly, nothing will
> +   be reserved.
> +
> +   However, note well that on some architectures like s390, unaligned start
> +   addresses are rounded up instead, and the reservation starts at the next
> +   aligned address.

Then it sounds like s390 isn't doing a right thing. crashkernel=x@y is
supposed to be an expert command, means you know very clearly the memory
layout and occupation of the current system, and you want to reserve the
memory region exactly as you see. Rounding up will obviously break the
semantics. Anyway, it's up to s390 dev.

>  
>  2) range1:size1[,range2:size2,...][@offset]
>  
> @@ -341,7 +345,8 @@ Boot into System Kernel
>  
>     On x86 and x86_64, use "crashkernel=Y[@X]". Most of the time, the
>     start address 'X' is not necessary, kernel will search a suitable
> -   area. Unless an explicit start address is expected.
> +   area. Unless an explicit start address is expected. Note that X, if
> +   explicitly specified, must be aligned to 1MiB (0x100000).
>  
>     On ppc64, use "crashkernel=128M@32M".
>  
> diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
> index dce9b8f3ae98..91592d86e998 100644
> --- a/Documentation/admin-guide/kernel-parameters.txt
> +++ b/Documentation/admin-guide/kernel-parameters.txt
> @@ -1061,7 +1061,9 @@ Kernel parameters
>  			upon panic. This parameter reserves the physical
>  			memory region [offset, offset + size] for that kernel
>  			image. If '@offset' is omitted, then a suitable offset
> -			is selected automatically.
> +			is selected automatically. Some architectures require
> +			offset to be aligned, and will fail to reserve anything
> +			if it is not properly aligned.
>  			[KNL, X86-64, ARM64, RISCV, LoongArch] Select a region
>  			under 4G first, and fall back to reserve region above
>  			4G when '@offset' hasn't been specified.
> -- 
> 2.56.1
> 

