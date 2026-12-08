Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B28D606A32D
	for <kexec@archiver.kernel.org>; Tue,  8 Dec 2026 01:35:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1dftCYKZ;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=sBcurVI+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ADbJgkl7sR5SSc/jhceDdJqAxjIJCYsN42aRFZizgp8=; b=1dftCYKZYe1SUJ3PhfJm/OaIlA
	J5j1lR75AU4LSR084LkHS7rwnFWBPLvmNfHbBUiqonv3jzX0GySgjrJ+K+88H63aN4nihCjzGg4Pq
	/42j27iUoG3LYlEJsBtWretHGWZ0M9Sz1gUznzIlj0XSN0b2wtOD/HDbGwrFE7LgyA/Qk3R28Mrns
	8BlrLo1uPn/VW3dM02MZzSli/2GZRqSoSFYkFf1bZ4cdTTKok/CwNkIs3c1a55bDR0WweW/QFoDUF
	Mt5Ow7bRVxOYUBLW+pzaNLmmWg9fyPIDl4qb5egbS9sgBKhsbaIHKfSteG2hvR8ufAAN1+/6hiFrr
	/PIRxuKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xak6g-00000007vYd-3U9S;
	Tue, 08 Dec 2026 01:35:02 +0000
Received: from out-87.mta0.migadu.com ([2001:41d0:1004:224b::57] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xak6d-00000007vXw-1DTt
	for kexec@lists.infradead.org;
	Tue, 08 Dec 2026 01:35:01 +0000
X-Envelope-To: kexec@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=fMOW71Y3v6hSm7RCtI4owosD97fpsJaoFJ471FWV+O8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796693696; v=1; x=1797298496;
 b=sBcurVI+qhFYQTy3xHmm+i5GgscgqrXrM5FtrY7dUxrZLZVz0KRHJEDxFwUFGr5ulSMBA7aJ
 /Fg/tjL7fJP1GIYEW+HG5gvzedc8dgjvlN1qBWP0cYiSxZew7Zt7MjgkqGZfkVhP1qyTW9vbq+u
 1b/Fnu67bpinOjSok7ThwnoI=
X-Envelope-To: kexec@lists.infradead.org
Received: by mta10.migadu.com with ESMTPS id 0cc29c44e3fe0f2c;
	Tue, 08 Dec 2026 01:34:56 +0000
X-Mizu-Trace-ID: 0cc29c44e3fe0f2c
X-Migadu-Flow: FLOW_OUT
Date: Tue, 8 Dec 2026 09:34:43 +0800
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
Subject: Re: [PATCH v2 2/3] crash: Don't report a misaligned crashkernel
 offset as memory in use
Message-ID: <axdes7eMVnwwV0kk@fedora>
References: <cover.1796675686.git.chris@chrisdown.name>
 <aee3971352153a06f24f3c650a1d81d3c8ddec8d.1796675686.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aee3971352153a06f24f3c650a1d81d3c8ddec8d.1796675686.git.chris@chrisdown.name>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_173459_991288_091552A6 
X-CRM114-Status: GOOD (  20.47  )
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/07/26 at 12:35pm, Chris Down wrote:
> When the offset in crashkernel=size@offset isn't aligned the way the
> architecture requires, reserve_crashkernel_generic() can't reserve
> anything. Rather unhelpfully, it then prints the following:
> 
>     crashkernel reservation failed - memory is in use.
> 
> But that is codswallop, the problem is that it's not aligned, not that
              ~~~~~~~~~
Please also take care of non-native native english speaker, I am sure
they need look it up.

> the memory is in use.
> 
> To fix this, let's check the offset's alignment before trying to
> reserve anything, and tell the user what it must be aligned to. With
> this applied, crashkernel=256M@1000500K on x86 gives:
> 
>     crashkernel reservation failed - offset 0x3d10d000 is not aligned to 0x100000.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>  kernel/crash_reserve.c | 5 +++++
>  1 file changed, 5 insertions(+)
> 
> diff --git a/kernel/crash_reserve.c b/kernel/crash_reserve.c
> index d3364242e3a9..817cfe6b7d93 100644
> --- a/kernel/crash_reserve.c
> +++ b/kernel/crash_reserve.c
> @@ -400,6 +400,11 @@ void __init reserve_crashkernel_generic(unsigned long long crash_size,
>  	if (crash_base) {
>  		fixed_base = true;
>  		align = CRASH_FIXED_BASE_ALIGN;
> +		if (!IS_ALIGNED(crash_base, align)) {
> +			pr_warn("crashkernel reservation failed - offset 0x%llx is not aligned to 0x%llx.\n",
> +				crash_base, align);
> +			return;

This is a good one to improve, thanks.

Acked-by: Baoquan He <baoquan.he@linux.dev>

> +		}
>  		search_base = crash_base;
>  		search_end = crash_base + crash_size;
>  	} else if (high) {
> -- 
> 2.56.1
> 

