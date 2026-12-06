Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E491D606A321
	for <kexec@archiver.kernel.org>; Sun,  6 Dec 2026 21:35:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kVgXYHYz;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=IdctIe4e;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=DcSy6UYe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:Cc
	:To:Subject:From:References:In-Reply-To:Message-ID:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=E6UI+cOCl7ItG/T2LRtsp+lUWwttJQMfuDBb9yBWceI=; b=kVgXYHYzmS6TIoqkdlte3RJqn1
	XoBUPTyzzhCy4psyEHYn2tFnpuMSrTaSm3lxQXTbtAylxhwnx0XYvc7mAsnALGPz4e1g+U9kmo7WY
	FYBcctwlNkRKRpQf2hLronH6YCGhNyl6iiwLIkfgXvvTQVGsVlewZfeFOpKMDvcAJjD2QAH4PJNn1
	8e0KJeYnl+Bk2cvi4UTQfFEuSerJk+5s3web0HPkHbzWTY9Ut1koj/iduUYD2HUiwgb+gOdvOlR1r
	5g7IwcStyi4BegGT2lZsTJxrTMw7cdzP6VDHYVD9ztm7s8jEZQ4mPSK4tGc4VQHYkhwHZZGC7ZQI9
	h4smKZAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaJt9-000000046oM-2WCL;
	Sun, 06 Dec 2026 21:35:19 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaJt8-000000046lo-0Uii
	for kexec@bombadil.infradead.org;
	Sun, 06 Dec 2026 21:35:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:MIME-Version:Cc:To:
	Subject:From:References:In-Reply-To:Message-ID:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=E6UI+cOCl7ItG/T2LRtsp+lUWwttJQMfuDBb9yBWceI=; b=IdctIe4edzUqqYhnFlf8/xEI56
	0b47jNq2/3yJv0+uJ8yldovn8fjpR8QjAJQVOPYDIJvOtsb0lbSGY4uJ98pb15sknnfEuu3WG3Uv3
	CeBFwUSzP+ZUE3wuXRCSHXawaiYSwY0ZxgppW/z8tL9kPFv3uOv7deMSpI5wLQG4jLDPeQlG5afI1
	PfKJZWshUU7E/OxF/NKkPLpK4qojsb+lx0+SHN9rR/+sfbxrwrlRJBVkPTg7R/sXlmwvxcgZ1IJt/
	ucVfe+4ZBJFzusDGb7jVNutx2ZrMiLbFmg8y67Coh+YlkZnt/U+JQWuUkw6MPfx2I7rYHtxh22iRH
	hd03AGTw==;
Received: from mail-yw1-x1132.google.com ([2607:f8b0:4864:20::1132])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaJt4-0000000FpGL-1DQN
	for kexec@lists.infradead.org;
	Sun, 06 Dec 2026 21:35:16 +0000
Received: by mail-yw1-x1132.google.com with SMTP id 00721157ae682-8b4efdc8c20so15110027b3.1
        for <kexec@lists.infradead.org>; Sun, 06 Dec 2026 13:35:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796592910; x=1797197710; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=E6UI+cOCl7ItG/T2LRtsp+lUWwttJQMfuDBb9yBWceI=;
        b=DcSy6UYel3psTEP4IM7681YoD6C7fLgr/eYrJB1PbnAnM8GEzzGI1eNHA6q/gb8Pn3
         werFRiOq5/kxB8vxE0SA6jCVP4LunBkKvMgSPDhGF094BEU8tIVG8gAAsYhVkRI4WzEC
         /D1xVD/qufryj+uRn5NX5hoRxEXjwO1P3BQks=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796592910; x=1797197710;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E6UI+cOCl7ItG/T2LRtsp+lUWwttJQMfuDBb9yBWceI=;
        b=1KSt71DuyrK4TSepszT52XKm/VNVapCwILhsqFRcBpyrD2nkmDlijSkbnB881bXqUA
         NU0ycJNXVTeLlnvSij0kyojr/nSmKDrn6gmdgBvMAnHRTRRT7XsKUZTs1SWtDEGn7bpj
         WusEXTff51YGZbrodP9L3S6W926t9INWBfbT76bl6X/tKVIXgmSh6+yjQZa+T+aQF152
         y0MnzJW6F6pMTAc6uiRfMEZK6/5iBRzYtKUXX+GlNfSiA15vtjnOZujlM/e3Fhgp+Q8f
         wrT8fD5JLj4mXOBqr7rj0oNu37hInxjliCoFsD1g2kjiE92daM44cdcZPkxxUWL1GmAT
         +6OQ==
X-Forwarded-Encrypted: i=1; AL+hErFtWYzSBfMvFvJycxkmo5Ww+l2FYc0MJQxOGzRnaSscTnzxdBTlY0QZhfJCNZVjJDEkZ8WXZw==@lists.infradead.org
X-Gm-Message-State: AB4q+uGqowAKgtLXK0vA9u3OhVFojF4XYBFSY1pf9A44jY3hG061/CP9
	3u7qKElfUlOpRzyFSHIvVwLGVCRtNFr1oSL/Ms3N3V0gCiYyQuBW6P47inCQ9DV0c20=
X-Gm-Gg: AZFdTZe3QnyU2WyWwvTU78vCIruchOzXO6W58UAGECXDfOpFTwE6gu4ban9M6wpZLUB
	gyvOl5cqp5zNT4r9tkckb2rwOXEZl20n2ljVCjKxOa1/pn6tv47rl1xWQfjGECEUVVwWXzX3lNr
	wT5/nw84n/r1eP3ssZYozpU0pXD+F5s9tMJ6LtNNbbiH79bpDGvGKO00Z/wEJrgRLAoekPw9Ths
	xxEwQHALqI2Jp7OGunVHqgszmh7GRBKJvW0wW9iJDwoAQu3dQteEhDXnZDkn/8Px1q9LVqbRob+
	w5828dXZBjtrmc7ATG6NNtnD/TlCkjHbUSaq4QjBw9KskVS9R3UI6+Ljbac3yEOlHfYQqkeBIGw
	CKK9aT/DUArt6oKNORAR0A8EsCiXEZwKCBrzmyFx1QUo4pNbro7t6XGtw3uzBQDeFWJ5I/l6kL9
	BEBs1q0zCNvQV1flGCzbIGlPZPJPQljZ83D3de4zBY6y8uuDygrZQ8gZLxl6RjSbOV4V2sZAVPq
	Up6Ns2ltnkdSPvKJ5s0axih3pIzq2hfewvWp64cOQEWgE8qj4pgJZ+aeQtEVBohhualf7hBENeO
	/zVRy1RgQCvmGe0y/EInfukS8llg0buvwOg3fizAhR/ATO0fgYoJUVdN2k+P87exinJvqD5wjd9
	31kpxWssQ+04zHT4josFXUZ460fg2x+iWxqdHxMNm/gfeszdNZ35/zoQvtJB6cSPcZVKy+SbVvY
	2sjGVY7m8Xgfh2NzcO1HF0mRyV/Z07IK68CgCWPMl8y1j6oFEZeSBESPHvOv9D/euXRqyrv0K7Y
	gMNb+O886eCseEqu95nLLdY
X-Received: by 2002:a05:690c:6611:b0:8b4:f7fc:6352 with SMTP id 00721157ae682-8b660e070demr37214547b3.69.1796592909962;
        Sun, 06 Dec 2026 13:35:09 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660df4977sm37496967b3.37.2026.12.06.13.35.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:35:09 -0800 (PST)
Date: Sun, 06 Dec 2026 13:35:06 -0800
Message-ID: <d111263f759cdf0ecbe91347784ee3f862f798bd.1796592593.git.chris@chrisdown.name>
In-Reply-To: <cover.1796592593.git.chris@chrisdown.name>
References: <cover.1796592593.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [RFC PATCH 1/3] mm/cma: honour memblock flags in multi-range search
To: Mike Rapoport <rppt@kernel.org>,
    Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>,
    "Liam R. Howlett" <liam@infradead.org>,
    Vlastimil Babka <vbabka@kernel.org>,
    Michal Hocko <mhocko@suse.com>,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    Pasha Tatashin <pasha.tatashin@soleen.com>,
    Pratyush Yadav <pratyush@kernel.org>,
    Alexander Graf <graf@amazon.com>,
    kexec@lists.infradead.org,
    Muchun Song <muchun.song@linux.dev>,
    Oscar Salvador <osalvador@suse.de>,
    Frank van der Linden <fvdl@google.com>,
    Tarun Sahu <tarunsahu@google.com>,
    Samiullah Khawaja <skhawaja@google.com>,
    Suseendran Bhaskaran <suseendranb@google.com>,
    Changyuan Lyu <changyuanl@google.com>,
    kernel-team@meta.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_213514_586166_E23299EA 
X-CRM114-Status: GOOD (  16.52  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Suseendran Bhaskaran <suseendranb@google.com>

When single-range CMA allocation fails with -ENOMEM (for example, across
a memory hole) and falls back to cma_find_free_range(), the search
passes MEMBLOCK_NONE to for_each_free_mem_range() instead of
choose_memblock_flags(). On KHO boots, hugetlb_cma_reserve() runs in
mm_core_init_early() while kho_noprsrv_only is active and before
kho_memory_init() reserves preserved pages in memblock.reserved, so
ignoring choose_memblock_flags() can place multi-range CMA areas
directly over KHO preserved memory.

To fix this, honour the active memblock allocation flags so KHO
preserved memory is skipped, excluding mirror-only filtering since
free-range iteration does not fall back to non-mirrored RAM.

Found by code inspection.

Fixes: d59f43b57480 ("memblock: add support for scratch memory")
[cdown: update changelog for pared down patch and reduce to flags]

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/cma.c      | 12 +++++++++++-
 mm/memblock.c |  2 +-
 mm/mm_init.h  |  2 ++
 3 files changed, 14 insertions(+), 2 deletions(-)

diff --git a/mm/cma.c b/mm/cma.c
index de35cfc02340..3e5f69f315db 100644
--- a/mm/cma.c
+++ b/mm/cma.c
@@ -508,11 +508,21 @@ static int __init __cma_declare_contiguous_nid(phys_addr_t *basep,
 static phys_addr_t __init cma_find_free_range(phys_addr_t align,
 		phys_addr_t size_align, int nid, phys_addr_t *basep)
 {
+	enum memblock_flags flags = choose_memblock_flags();
 	phys_addr_t start, end, size;
 	phys_addr_t max = 0;
 	u64 i;
 
-	for_each_free_mem_range(i, nid, MEMBLOCK_NONE, &start, &end, NULL) {
+	/*
+	 * Only use memory that memblock itself can allocate from. After a KHO
+	 * kexec, the rest may hold memory that the previous kernel preserved,
+	 * and that memory is not reserved in memblock yet. Mirrored memory is
+	 * only a preference for memblock allocations, so don't limit the search
+	 * to it.
+	 */
+	flags &= ~MEMBLOCK_MIRROR;
+
+	for_each_free_mem_range(i, nid, flags, &start, &end, NULL) {
 		if (start < SZ_4G)
 			start = SZ_4G;
 
diff --git a/mm/memblock.c b/mm/memblock.c
index a450092a80fb..d81f2074e16e 100644
--- a/mm/memblock.c
+++ b/mm/memblock.c
@@ -172,7 +172,7 @@ bool __init_memblock memblock_has_mirror(void)
 	return system_has_some_mirror;
 }
 
-static enum memblock_flags __init_memblock choose_memblock_flags(void)
+enum memblock_flags __init_memblock choose_memblock_flags(void)
 {
 	/* only use KHO_NOPRSRV memory for kho early boot allocations */
 	if (kho_noprsrv_only)
diff --git a/mm/mm_init.h b/mm/mm_init.h
index 9ee9bcb8e672..245baa769add 100644
--- a/mm/mm_init.h
+++ b/mm/mm_init.h
@@ -10,6 +10,7 @@
 
 #include <linux/types.h>
 #include <linux/init.h>
+#include <linux/memblock.h>
 #include <linux/mmzone.h>
 #include <linux/jump_label.h>
 #include <linux/printk.h>
@@ -99,6 +100,7 @@ static inline void mminit_verify_zonelist(void)
 
 extern bool mirrored_kernelcore;
 bool memblock_has_mirror(void);
+enum memblock_flags choose_memblock_flags(void);
 void memblock_free_all(void);
 
 void memmap_init_page(struct page *page, enum zone_type zone, int nid);
-- 
2.56.1


