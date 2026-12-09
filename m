Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36C17606A31D
	for <kexec@archiver.kernel.org>; Wed,  9 Dec 2026 02:04:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D+QBNkpc;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mjLgC8EL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=paR2Y1nmRWjWjCdIRbv26gvIDl2BC7UPKVT4Nf8cJaA=; b=D+QBNkpcsYWj+JVlx6NYyF6pGN
	5phe6tMHUyLoVSWqFXm64tlIcHiwGgNnbGrWYDstu10YHjqC/9WMUVGeg3Z3YQc6L2kmtuT68lVrq
	W62KnRTr+FEG+rXT24jluSsUVuQH2eTjc27FT1MHDoOhPzUmMbQzWAyHfhUTUtSyoDImXCPeFtBFL
	E0dwK0JQqootVUiqNhjtw1QjuPEL05oq7xIt98TV7TxW50vUT3XqLTf683X43+6hiYubp6EF8hsJ9
	imPa1mHeEZMPfHu6qiJsPa2As5jAUuebR7egtdkeiKR9/gsTKws4UbfIFLlk1lULk+oQNdoW2mJRC
	IjHpIYQw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb72j-0000000AiAy-3b6K;
	Wed, 09 Dec 2026 02:04:29 +0000
Received: from out-14.mta0.migadu.com ([2001:41d0:1004:224b::e] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb72Z-0000000AiAU-2BQv
	for kexec@lists.infradead.org;
	Wed, 09 Dec 2026 02:04:22 +0000
X-Envelope-To: kexec@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=W2YFb/hBE8xSYVJHcfITfOr2IpS+C1BUM0XFQzVfves=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796781855; v=1; x=1797386655;
 b=mjLgC8EL5A2LGz4XleNjQ9xnPT54NsVrCGx/ffDruI+MdyjMxMy8rR53nNUBey4ChZUDtLgV
 yEMvVkmBXlTyOhspj78utebkRvAEmEyZB0TqX2cfN0She8pCjcfvJYSZErFEedgugNzxcRoe/12
 eiBLLD7LJYRxZmvNXWrNmi1E=
X-Envelope-To: kexec@lists.infradead.org
Received: by mta10.migadu.com with ESMTPS id baaf88e60cbb2de9;
	Wed, 09 Dec 2026 02:04:15 +0000
X-Mizu-Trace-ID: baaf88e60cbb2de9
X-Migadu-Flow: FLOW_OUT
Date: Wed, 9 Dec 2026 10:04:02 +0800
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
Subject: Re: [PATCH v2 1/3] x86/crash: Reserve crashkernel=size@offset at
 1M-aligned offsets again
Message-ID: <axi3EnKv1hFL4aIt@fedora>
References: <cover.1796675686.git.chris@chrisdown.name>
 <6bb98c3aebf7c7fe676f688283f05a595ee3ebea.1796675686.git.chris@chrisdown.name>
 <axddnIkRAqLNROH-@fedora>
 <axh4x0v09kkbZT4C@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axh4x0v09kkbZT4C@chrisdown.name>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_180420_561524_012A8B54 
X-CRM114-Status: GOOD (  23.11  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/08/26 at 04:38pm, Chris Down wrote:
> Hi Baoquan,
> 
> Baoquan He writes:
> >Wondering if above paragraph should be put into cover letter or
> >somewhere else.
> 
> Sure, I'll move it to the cover letter in v3.
> 
> >The patch is good though, it adds back a corner case of the fixed base
> >behaviour. I am also thinking if only patch 2 is good enough to unify
> >the behaviour on all ARCH-es, but not specialize one on x86_64. Anyway,
> >I don't oppose patch 1, and will see if there's convincing reason added
> >to make it necessary.
> 
> The main reason is that it's a regression for x86 users. Up to v6.6,
> x86's reserve_crashkernel() asked memblock for 1M alignment when given an
> offset, and only used CRASH_ALIGN when it searched for a region itself.
> So a command line like crashkernel=256M@1000M that worked for years stops
> reserving anything once the machine moves past v6.6. With only patch 2
> they would at least be told why, but they'd still have to go and change
> their config.

OK, I remember I intended to make the change because I wanted to unify
the bahaviour on all ARCH-es, further to simplify code. As you can see
there are a lot of cases handling mixed with different arch specific
handling about crashkernel reserving and kernel loading.

I am fine if people complain about it and change it back. It makes more
sense if it's met in practice because several years has passed,
I haven't heard any complaint about it until now. Anyway, I will ack
your v3 becasue the change seems few.

> 
> arm64, riscv and loongarch already used their CRASH_ALIGN for an explicit
> offset before they moved to the generic code, so x86 is the only one
> where the conversion changed which offsets are accepted. In that sense
> patch 1 keeps each architecture where it was, rather than giving x86
> something special. As far as I can see the 16M for an explicit offset
> wasn't discussed when x86 was converted, but please do tell me if there's
> context I'm missing here.
> 
> I'll put this in the commit message for v3.
> 
> Thanks!
> 
> Chris

