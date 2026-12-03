Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE51D606A322
	for <kexec@archiver.kernel.org>; Thu,  3 Dec 2026 11:58:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Y49CP+5H;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k62U614h
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bzBRamRFllkCRz0gAO4DGuyud52GWwYzVAOlsIgqUZ8=; b=Y49CP+5H8e9ufhtpxjjKi/GQZN
	FxmUC4xrg0onGqK1HlNdiODdQ7h7jSHpkXP78qX6MuYVu2VH2otbMIp1PDTcDZvV8DvaNlfpdik4x
	abKofjJP5OHnLTwM9c4IQLT+bTGH2/U3/Aw/3fUeNmzaNdYv09zwAlMWre7qTD1tqNLf60ppdNUgP
	psTYN+gSd0ec1dpXye9u+j8BbUM4jIdJiCbTpRAFvkO1SjwJXRdeBelBrYloowx5pxlV2FkM+f+YB
	msORqW3b2ukTSN/0PE5Fmy1N7fGFMeB3On+TiGjJU/Cz2JzGNisSZbfY/qJrM9MeZexAbk/cB4vix
	NgcgXWFg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5SK-0000000EUm3-1qj9;
	Thu, 03 Dec 2026 11:58:32 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5SG-0000000EUkJ-1mQL
	for kexec@lists.infradead.org;
	Thu, 03 Dec 2026 11:58:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2CCA7417C7;
	Thu,  3 Dec 2026 11:58:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26EF11F000C1;
	Thu,  3 Dec 2026 11:58:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796299106;
	bh=bzBRamRFllkCRz0gAO4DGuyud52GWwYzVAOlsIgqUZ8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=k62U614hL9JYqb19MrvOWCRYi1LzVh33alMwiMXf6E5x3+6aWVmym8YZbSWZcVk31
	 638NvRfbpgc/44WUaZfmOyKXDb+/s3k8yNvlzjAKGUbFp99mz6qqX+wwHifBRZZk9e
	 KJ0GkBJ11YDOmDaLYYFLB+cjWJSKFCZcv+A+W2c7mxjALBqH+YrVfe6XfuCOSnxbgZ
	 RCQIT8R8bIJwvr8hVBHd7oVXgFhVyK3R+Kus17+L/CwoqNcJiltDkkMC8LJ7vOHKZZ
	 /SZ2eyVeF32e6etZC/LIYUYXzWrE1r6np1y9fvu+UWTuprD8hJXl1Y/g9/QxAPqA/6
	 AtxKRvNVUDZrg==
Date: Thu, 3 Dec 2026 13:58:19 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: pasha.tatashin@soleen.com, pratyush@kernel.org, graf@amazon.com,
	kexec@lists.infradead.org, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v2 0/2] kho: handle failures to reserve preserved memory
Message-ID: <axFZW1fItr5SG2mF@kernel.org>
References: <cover.1796126791.git.chris@chrisdown.name>
 <aw__6WRiKa_bS8j2@kernel.org>
 <axDaypwkJOzTjqxY@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axDaypwkJOzTjqxY@chrisdown.name>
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chris,

On Wed, Dec 02, 2026 at 06:58:18PM -0800, Chris Down wrote:
> Hi Mike,
> 
> Mike Rapoport writes:
> >If memblock_reserve() fails we are in a very unhappy place.
> >Do you think we really should worry about KHO state when we won't pass
> >through mm_core_init() anyway?
> 
> I am not an expert in memblock for sure, but as far as I can see the
> following can happen reasonably:
> 
> 1. The memory map is allocated in mm_core_init_early(), so the walk has
>    its memory already.
> 2. kho_memory_init() is the last thing before memblock_free_all(), so
>    nothing between the walk and memblock_free_all() allocates from
>    memblock.
> 3. memblock_free_all() may have to grow the reserved array itself, but it
>    stops restricting allocations to bootmem before it does. Once it has
>    run, the kernel has plenty to work with, including whatever the walk
>    failed to reserve.
> 
> Or am I missing something?
> 
> I've now also managed to hit this without forcing the failure. I
> preserved a memfd whose 140000 pages are interleaved with another
> file's, so that each page is a range of its own, and used reserve_mem=
> to fill most of the next kernel's bootmem. Without the series, that
> kernel logs
> 
>     memblock: Failed to double reserved array from 131072 to 262144 entries !

We really don't want to get to 262144 and even 131072 entries in
memblock.reserved :-D

> for each range it can no longer reserve, and then boots to userspace as
> usual. Retrieving the memfd there fails with -EIO, with
> kho_restore_page() warning that the magic is gone. With the series, it
> logs the failure once, drops the handover and boots.
> 
> It's still unlikely, since it needs badly fragmented preserved memory
> and a bootmem that's close to full, although it will get easier to hit
> if we manage to shrink bootmem. But the kernel doesn't die when it
> happens. It carries on with preserved memory in the page allocator, so
> I think it's worth handling, but please do tell me if there's context
> I'm missing here.

Right, with limited bootmem and badly fragmented and spread all over the
place preserved memory we can hit failure in memblock_reserve(). 

I'll take v3 with Pratyush's comments and my nit picks addressed.
 
> Thanks,
> 
> Chris

-- 
Sincerely yours,
Mike.

