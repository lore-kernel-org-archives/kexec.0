Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73E5B606A320
	for <kexec@archiver.kernel.org>; Fri, 25 Dec 2026 02:27:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SdGfO/1b;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Jn5Xcfav
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xn0n4BZbehI+YERr43kp1REN0PsICt5RnkxnjdiB8r0=; b=SdGfO/1btnEpudy6NLSsQ1HiSt
	no40g9R2ycLvd2RJ/AEPtBhqpOf5XqT7mhs6pxZBBvC/taK8SYJ32eZ0ZyJslYOhBUTblrrvUe6cu
	xPkofGoUH/ZBa78gQHVA5Z1ZfI6oeKah2Qluqvo1ZK6B4FK2bQYrB5bRLyHXxcFKAKyb8nVsCMmI+
	S5SPq09yNB4NukSJpEl/8D6DmQF2oFCoRnGJzTLqY2gFvHnKkGnYMLDBW070Z6oDjGVGpGzywNIXN
	ijo0r9bUoyIvvuJphBQXfKt2bTs7qzRt9TdCvuivuCNplLJhgK6TwMaugZQCor3zNJuJ9I68GzC5E
	/efNb1rQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgv1O-0000000FuJC-0Gly;
	Fri, 25 Dec 2026 02:27:06 +0000
Received: from out-60.mta0.migadu.com ([2001:41d0:1004:224b::3c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgv1J-0000000FuId-3lCN
	for kexec@lists.infradead.org;
	Fri, 25 Dec 2026 02:27:03 +0000
X-Envelope-To: kexec@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=E0LsBnmKwPH5Jy3PGKPlAabNhWEom4eS/2sPs8vvLq0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798165615; v=1; x=1798770415;
 b=Jn5XcfavdXGOSDBjsGeMjg9/Og0Y7/czE9W8n2MFNe15wOSdUjpNgLIA9hMNJ9M59PhmRxXK
 lBamHwPpfK1ZePX2Pzicw7jyXBpIp34iGZ/sDdZA5zc0FmfOgwSfsl2E0cjh89kUrhWVs3vl4cO
 4VYQ2g5yr06fo1Jog1nIChbg=
X-Envelope-To: kexec@lists.infradead.org
Received: by mta11.migadu.com with ESMTPS id 6de97f0624a1d8cd;
	Fri, 25 Dec 2026 02:26:55 +0000
X-Mizu-Trace-ID: 6de97f0624a1d8cd
X-Migadu-Flow: FLOW_OUT
Date: Fri, 25 Dec 2026 10:26:46 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: Pasha Tatashin <tatashin@kernel.org>, akpm@linux-foundation.org
Cc: rppt@kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	kexec@lists.infradead.org, pratyush@kernel.org
Subject: Re: [PATCH] MAINTAINERS: remove Andrew Morton from KDUMP and KEXEC
Message-ID: <ay3UZn6kCuMpu5o8@fedora>
References: <20261222195745.1699770-1-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222195745.1699770-1-tatashin@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_182702_143923_24F442C6 
X-CRM114-Status: GOOD (  11.27  )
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/22/26 at 02:57pm, Pasha Tatashin wrote:
> Kexec and kdump changes have been going through the dedicated liveupdate
> tree (git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git)
> for several cycles now.
> 
> Remove Andrew Morton from the KDUMP and KEXEC MAINTAINERS entries to
> conclude the handover. Thanks to Andrew for maintaining kexec and kdump
> and helping with the transition.

Thanks a lot for helping maintain kexec/kdump all these years, Andrew.
I have learned a lot from you, thanks again.

Acked-by: Baoquan He <baoquan.he@linux.dev>

> 
> Acked-by: Andrew Morton <akpm@linux-foundation.org>
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
> ---
>  MAINTAINERS | 2 --
>  1 file changed, 2 deletions(-)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index bbd8d7748bd7..bec10df2bb02 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -14423,7 +14423,6 @@ F:	lib/Kconfig.kcsan
>  F:	scripts/Makefile.kcsan
>  
>  KDUMP
> -M:	Andrew Morton <akpm@linux-foundation.org>
>  M:	Baoquan He <baoquan.he@linux.dev>
>  M:	Mike Rapoport <rppt@kernel.org>
>  M:	Pasha Tatashin <tatashin@kernel.org>
> @@ -14772,7 +14771,6 @@ F:	include/linux/kernfs.h
>  F:	tools/testing/selftests/filesystems/kernfs_test.c
>  
>  KEXEC
> -M:	Andrew Morton <akpm@linux-foundation.org>
>  M:	Baoquan He <baoquan.he@linux.dev>
>  M:	Mike Rapoport <rppt@kernel.org>
>  M:	Pasha Tatashin <tatashin@kernel.org>
> -- 
> 2.98.0.rc2.307.g244b56dba8-goog
> 

