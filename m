Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2548606A334
	for <kexec@archiver.kernel.org>; Mon, 30 Nov 2026 07:49:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z6EyYTQT;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ya6hLtAC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=itMvXpZARcxMn2QYKFtNxNrfB0jquHmLMeQh0Bf1orQ=; b=Z6EyYTQTrFbpnH
	BGp89iQMbrNMpz5Bh0kwZnvQlCIuKH6LKlakmnywa3QBo2/nKCPnX3bjoijqYL1CG7Nt6CY7aU9ZS
	H3teFBTKKFlqn8C8j2XSJfIP/cAWOmFBGzqRoJ9f6PVvHycmO2TWdqQaVG+yfaalv/a4rVpJLkywI
	cq4HU0v+l0Ey5SxrBtvJc+s0s9hFjaaUzuX3BSncqvmA1m1/lofI7ldeQGLndr5Gl6QnnmzTFrGEp
	wSdwGIUceiwB5eNRGy9//1uFMsZ5f5FtBKKcg1tpoeFKKO07dKrQU3FtiMc9BShC5+FMDRDeYYhek
	FhB7zUAzT+0zDAwDAxEw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXw8Z-00000003ee7-18Lc;
	Mon, 30 Nov 2026 07:49:23 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXw8X-00000003edT-2xHo
	for kexec@lists.infradead.org;
	Mon, 30 Nov 2026 07:49:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4D53D43231;
	Mon, 30 Nov 2026 07:49:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40DAE1F000C1;
	Mon, 30 Nov 2026 07:49:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796024960;
	bh=itMvXpZARcxMn2QYKFtNxNrfB0jquHmLMeQh0Bf1orQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ya6hLtACenEG0Oz51q9epKD/pCwo1Knnpy2yBX/UxAWoYIyUrXS1kjTyCu2EYSsBd
	 +I3ZLD41sEO16Cq3rq4ZP73jui3HEqi9NnNqpi1/HgcMTyD/8n31euEUSMHU9dnsPJ
	 3HmFmQBcQkmFXOsbtWju8BYBUSjOYj1qPIUMapvqChpsLbggbga0aJKp/k3BO+xw5W
	 6ShHoTjktEdUoA5iQnyXXV2mGms3GqY50W8WbrT0JLIQ0upZ9OQhIt16p6jrnSI5FG
	 CptCwEIxrbWr/1gRmnR/t5tqwTAQ4b9agRwK0PyK4gEzLE6prH9stExqrj7JGTZn+N
	 AOe2VjcDiDevQ==
From: Mike Rapoport <rppt@kernel.org>
To: Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Chris Down <chris@chrisdown.name>
Cc: Mike Rapoport <rppt@kernel.org>,
	Alexander Graf <graf@amazon.com>,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	David Hildenbrand <david@kernel.org>,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] mm, kho: count KHO bootmem in CmaTotal and in zoneinfo's cma
Date: Mon, 30 Nov 2026 09:49:13 +0200
Message-ID: <179602494088.246013.16082861920715935273.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796006500.git.chris@chrisdown.name>
References: <cover.1796006500.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mike Rapoport (Microsoft) <rppt@kernel.org>

On Sun, 29 Nov 2026 20:19:22 -0800, Chris Down wrote:
> KHO bootmem is handed to the buddy allocator in MIGRATE_CMA pageblocks,
> so its free pages show up in CmaFree, but two of the CMA counters leave
> it out. CmaTotal in /proc/meminfo never includes it, and the cma line in
> /proc/zoneinfo includes it after a cold boot but goes to 0 after a KHO
> kexec.
> 
> Patch 1 counts bootmem in zone->cma_pages after a KHO kexec, as
> kho_init() already does on a cold boot. Patch 2 then adds bootmem to
> totalcma_pages after both kinds of boot.
> 
> [...]

Applied to liveupdate-7.5 branch of liveupdate/linux.git tree, thanks!

[1/2] kho: count bootmem in zoneinfo's cma after a KHO kexec
      commit: 87e70b5804ca0a315fd9f1539eff7f3d09a02674
[2/2] kho: count bootmem in CmaTotal
      commit: 0ec4b690e8cd27e58764892d8889f0046fdb3bd1

tree: https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux
branch: liveupdate-7.5

--
Sincerely yours,
Mike.


