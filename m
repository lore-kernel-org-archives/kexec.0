Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 442C2606A31A
	for <kexec@archiver.kernel.org>; Thu, 24 Dec 2026 10:54:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=h6MTwyHL;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i7CW6e/8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kldUuKnRlp2j8JmdfwjqliJS/0pRdCTwMnrgT8IquIw=; b=h6MTwyHLcAxTBP8Ryt0LSjEIVQ
	1SCYd9K9yvLq1kgjx5+7BeohY9t4TIvBdZWqU+6m7JaWCBqYxWxEt1IHcqNFgVKRVhUkWP72n4qF8
	rWKa1s7tOK8BcmpcmX8khbDQ17AvbC2GOI8yf+ZsYYnmN48x8NmxJiapJ+LEghu6YnaCqaTe68uoz
	9opSjbGbGRXFqOY+66jYTxyrHjbbZLY+Wp4hhWKVc8twIb1B2zY0H1alMkvFiAIt4nBeCGIXKVdqQ
	PUzqqXEkvfvRTEy9kxeXb9wYhrYxj+9bdex2xSQ4cbxyjy6wcq4GBlnO+jvj8ub3682ATRQZ3b5FY
	iPT/3FXg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xggSw-0000000EwEi-0MZT;
	Thu, 24 Dec 2026 10:54:34 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xggSu-0000000EwEM-0e3b
	for kexec@lists.infradead.org;
	Thu, 24 Dec 2026 10:54:32 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E497F403A2;
	Thu, 24 Dec 2026 10:54:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D6F11F000D9;
	Thu, 24 Dec 2026 10:54:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798109671;
	bh=kldUuKnRlp2j8JmdfwjqliJS/0pRdCTwMnrgT8IquIw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=i7CW6e/8M1P0/heQrxCHmGPvs0HePsqxf9v9OHqY4wao+qrXptN9nfXEVw4OI4SrA
	 XV6LH+qOfCwk81kv3sl6ULkZQ3mYTXw4SShMQkBXifARItJRoNpv6zK6si/9KdNzd4
	 Yfmxb6IXyeJzHUP/bOlSFvvmLSnyblqUkAz6oXo3MpbCYE1NzH6u3nRu6roq5Vq33p
	 OSXA5pqR7mSGq63YuQzJVu9M1OyDVzx0rKa+ebdRzIqFtbOq+yVMAbczFIbbWd5bLX
	 xQ8h+QU6CRZC9+I4ASJFSCbxlyBEzSF2txg6+rsVe+ARVFTHxsYqaUJ33Hc7INkeF1
	 BewWBfCrXRx1A==
Date: Thu, 24 Dec 2026 12:54:26 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: akpm@linux-foundation.org, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, kexec@lists.infradead.org,
	pratyush@kernel.org, baoquan.he@linux.dev
Subject: Re: [PATCH] MAINTAINERS: remove Andrew Morton from KDUMP and KEXEC
Message-ID: <ayz54jSAgghuJmc7@kernel.org>
References: <20261222195745.1699770-1-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222195745.1699770-1-tatashin@kernel.org>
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
X-Spam-Status: No, score=-22.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 02:57:45PM -0500, Pasha Tatashin wrote:
> Kexec and kdump changes have been going through the dedicated liveupdate
> tree (git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git)
> for several cycles now.
> 
> Remove Andrew Morton from the KDUMP and KEXEC MAINTAINERS entries to
> conclude the handover. Thanks to Andrew for maintaining kexec and kdump
> and helping with the transition.
> 
> Acked-by: Andrew Morton <akpm@linux-foundation.org>
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>

I'm picking it up for the next cycle, the plan is to send it to Linus in
the first -fixes pull request :)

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

-- 
Sincerely yours,
Mike.

