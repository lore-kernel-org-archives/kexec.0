Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFCC2606A32C
	for <kexec@archiver.kernel.org>; Mon, 30 Nov 2026 04:19:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G3xxcEIZ;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=jk5pVxsC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:Cc
	:To:Subject:From:Message-ID:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=p6+ieLLj5jw6EFiExKNyb2dtzLj92VNMsOmpzfUZ/9s=; b=G3xxcEIZqYMQt9oLatCHga3yIa
	nnu9nQUx286TyGaKaJ2EwrD1AAbW6LOo1MqDm34E/+vdQ/kLTAy3b1Go/XFdbBDx0TfjR6IfBca/P
	5f5OUhFY1qURLsRGc/gAm3Gf1ox9j9yHB3KguRUgbM4xE010G/JF75xXL3BvemVjlUR6qxRpLz9Nf
	p/OZDqjiq5sIXZAgb1fZeh7wl6BZFZIvPzeIGKuE69jmKT7/FWe0lqW+c9H7OI/FQSTqIt3i8J3RD
	AZ8mRIv3IvOL+8iqBxfTXoPnPRxzWQSqLxckhWljrL0eizBHJlUX5XdOZNrmT9a2tGUzD4nnFVHFU
	OK9Bf7fg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXsrR-00000003Bke-2lQz;
	Mon, 30 Nov 2026 04:19:29 +0000
Received: from mail-yx1-xb134.google.com ([2607:f8b0:4864:20::b134])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXsrO-00000003Bjl-3Dxz
	for kexec@lists.infradead.org;
	Mon, 30 Nov 2026 04:19:28 +0000
Received: by mail-yx1-xb134.google.com with SMTP id 956f58d0204a3-67da69e7c31so10958942d50.3
        for <kexec@lists.infradead.org>; Sun, 29 Nov 2026 20:19:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796012365; x=1796617165; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=p6+ieLLj5jw6EFiExKNyb2dtzLj92VNMsOmpzfUZ/9s=;
        b=jk5pVxsCwJwKn43gHgc6BQ1OHF2X+0iFzxd1/vx1WSoIZcquCNFqpjXK4eyLAcLONK
         V8ZSniE70l4o/dui+UHUo0NCPzmKh78yUz7dQozzYibvNDnhRB3GhQGgZ14nAaU3WpNV
         khb514ZVwr5pFzUf9yVqVOzUPk53fc+ofdP3w=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796012365; x=1796617165;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=p6+ieLLj5jw6EFiExKNyb2dtzLj92VNMsOmpzfUZ/9s=;
        b=KDSZBRxFTQW3kej83EqDWr0NWfnMOeIoodr4+p5B8T7yH9MItDyGkGzT6RwavRMN9n
         IXG7iXgl3iARdGkiV9LWXJo/RWLH07bQjDp9Mh00jAn/HldepAAIyZpScxWonJKcP3c2
         xGv2+Zl1ktARMeE9eP1naLjW4giPkELbSIzuvaOfk9ktqweRWoScSER8XxG8r989ZEbQ
         SQHrFqi6X9vOmXVnzp6WgKhmL+DLJzDPWA8O9NuZNM27hrJrKHUomuvxCmcnUefBrQsP
         3Q4FsXlCRwkPk1Sq4u1AO1a+IOhlcjfH5g6uxW5wXFQc671+7Ocu9flFHJeXr6CHpi1H
         4N9g==
X-Forwarded-Encrypted: i=1; AL+hErGJXRoqS2MYab/XDhj6tBardqxj78E478oZ6J2LVaXtXrg7sYjOBiDNa3DEHYnaZvpyaDtCjA==@lists.infradead.org
X-Gm-Message-State: APuU4Z/kUkJxXiDJl4WyTf5Eq+33lq98SW4XbSWcMt3oH+KQgT3xE1dz
	Z2sybTEyfwa1SdVP9ecBIjIQ2VATunmL3Dv8c6RA4xfm1fvOxXGPVjI4XCIprD7+mTI=
X-Gm-Gg: AZFdTZdq9aW8EC4G8qpGT+GSjLmJaa2scOyArvD9AAqxu7ilMdcNHFxJBk4w2vdKbc5
	Fp3Qb39WiFzoRWA6yHtsNURjJwNJZIPuh1nV5Fv1TxqEo5IBxkO8FU9UbJcWyeU8XU38XH0qGOQ
	d2KMZ2L955snRESurtWmUFs1JyvELdjHpRN4/8L/84s8k3j+k5C6tHAKUHfROjMotRpFkWYPJFS
	VtFbcIzi+52YqCeDtU1xPQA6r6S7IuOE9pr6tXYyj5VVJ/s+QrAwqxz4pIF22iGCvtahkFRLfw1
	C54FHUfz+4wiPwZpQAYEaSLhlG1vnaHLqNWoF87qVI+GGks1U9crmbHjDjSWtLvbMPz+6FgnYWP
	0CN4SMsOwgGBUVOpWb1kSGPldct9xpUR8esfWnC2sBL4IPEtZE2BYzlBYKXgZ37JHP54GZ/jNPx
	gV3ipRHu5upkllatn5egFfiUrguCHG1yU7w6mEGLXziIQ+xscmWYZAvw1BDBD0m/pMyJOe5yN5L
	OfiGuAj6YCUSAeGeAmVI75JQKMtHs5PP9gdTQJ7lMgcdg3MpG+TWBNdvujgGbVN43Y1LAk8Ui7E
	Cqr/q2V2qgd/59Ye7VayU1P8pNVyVvAOYjTg7G7tbMrBF1qrxb3AdKHBxT6jYxqFPIYbN5q2YzA
	FzcFluKCn0C+CGkvzql79w+2C7i+sDnVdfBrj0UNJUt6BpVGmzMcyn7okvjqQjEMMCOfaGBIKAx
	jXnuMGvy1LIsBFLtTCTON2YU522uxiXalSS4NeTTmoh4f+tfvD5wcD5qF1O1Ydaf6Vo7eCwcp4m
	j8wYQAA5GAM8k8Xrl7CNLI=
X-Received: by 2002:a05:690e:5d1:b0:67d:bdcc:4236 with SMTP id 956f58d0204a3-67df449a6a6mr9559140d50.75.1796012365490;
        Sun, 29 Nov 2026 20:19:25 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df3354fe3sm14604613d50.10.2026.11.29.20.19.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 20:19:24 -0800 (PST)
Date: Sun, 29 Nov 2026 20:19:22 -0800
Message-ID: <cover.1796006500.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 0/2] mm, kho: count KHO bootmem in CmaTotal and in
	zoneinfo's cma
To: Mike Rapoport <rppt@kernel.org>,
    Pasha Tatashin <pasha.tatashin@soleen.com>,
    Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>,
    kexec@lists.infradead.org,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    David Hildenbrand <david@kernel.org>,
    sashiko-bot@kernel.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_201926_816774_95EB4708 
X-CRM114-Status: GOOD (  10.52  )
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

KHO bootmem is handed to the buddy allocator in MIGRATE_CMA pageblocks,
so its free pages show up in CmaFree, but two of the CMA counters leave
it out. CmaTotal in /proc/meminfo never includes it, and the cma line in
/proc/zoneinfo includes it after a cold boot but goes to 0 after a KHO
kexec.

Patch 1 counts bootmem in zone->cma_pages after a KHO kexec, as
kho_init() already does on a cold boot. Patch 2 then adds bootmem to
totalcma_pages after both kinds of boot.

After a KHO kexec, part of bootmem is still held by early boot, like the
kernel image and initrd that kexec loaded there and some of the memmap.
Those pages are counted too, because they're still in MIGRATE_CMA
pageblocks and some of them come back as free CMA pages later on, such
as the init sections and memmap pages freed by hugetlb vmemmap
optimisation. Leaving them out would let CmaFree overtake CmaTotal
again.

The bootmem added to both counters comes from kho_init(), which runs long
after mem_init_print_info(), so the "Memory:" boot line doesn't change.

This came up in the thread about making bootmem visible to monitoring
[0].

v2:

- Rebase onto the liveupdate tree's next, where kexec_handover.c is now
  kho_core.c
- Say that kho_init() bypasses bootmem initialisation on a KHO boot
  (Mike)
- Add a comment on why pageblocks in CMA areas are skipped (Mike)
- Add before and after tables from a KHO kexec to both patches (Mike)

v1: https://lore.kernel.org/r/cover.1795928397.git.chris@chrisdown.name

[0]: https://lore.kernel.org/r/2vxz4id3wgu7.fsf@kernel.org

Chris Down (2):
  kho: count bootmem in zoneinfo's cma after a KHO kexec
  kho: count bootmem in CmaTotal

 kernel/liveupdate/kho_core.c | 39 ++++++++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)


base-commit: 0f80f5e2823eed06bd38315ca5077701e739017a
-- 
2.56.1


