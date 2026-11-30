Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1220A606A32F
	for <kexec@archiver.kernel.org>; Mon, 30 Nov 2026 04:19:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2EX65KhG;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=iBhcnTGS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:Cc
	:To:Subject:From:References:In-Reply-To:Message-ID:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LmaMKXovTk2TC8Cjqt2p2bH1UWAFcu2jc/CRzw5p0to=; b=2EX65KhGoJSgNVKu7x8trxr5X6
	V8PSEjVTYAkcff6vDfqPs+3hklWIzll4glTdlLDu6U9m4H8lJJc7bHOKVdHBpRYhTG2dROkJz66Ga
	0LZ3Goyn6UH438tVFzfmkbECK9Ls3XU85mWWR3pXUjpl3jgmQ/rA8xhgOALcsB1id9tleXvyy95m0
	QZHMlMNnl+3NPHxVNWL5zx8vlzadVJbFn6LmEJeiQeP1htRIIJKA/wUDx9XJ/0R5lRqyb8X9BTB0B
	YYuuPLAuw+hh+wG22TY7SS8gNWO/iAzSArErLSdASsqaNGoAywOKjWQKxsPC8jlxdcq0UkwEwoegl
	/PYbGVUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXsrT-00000003BlN-3HLu;
	Mon, 30 Nov 2026 04:19:31 +0000
Received: from mail-yw1-x1129.google.com ([2607:f8b0:4864:20::1129])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXsrR-00000003BkO-1xFR
	for kexec@lists.infradead.org;
	Mon, 30 Nov 2026 04:19:30 +0000
Received: by mail-yw1-x1129.google.com with SMTP id 00721157ae682-8b51389f58cso106618227b3.3
        for <kexec@lists.infradead.org>; Sun, 29 Nov 2026 20:19:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796012368; x=1796617168; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LmaMKXovTk2TC8Cjqt2p2bH1UWAFcu2jc/CRzw5p0to=;
        b=iBhcnTGSGua9HXxO/QcgBanHJ7bumWTZcUYFbxeMZuugClVklX8UEcpB7qVfHgQZHJ
         I6rI1wLiwDwP9cIAzFQPz8RV6thaLqesOiltQ1c13IXaPuysgErcl9O4BFAgKqMlxgFg
         EVtvgmGgZXaoNP7V4IiAuBXf2Z0OxSDmt2i7Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796012368; x=1796617168;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LmaMKXovTk2TC8Cjqt2p2bH1UWAFcu2jc/CRzw5p0to=;
        b=F6wphrQARUm+hJPiM0pWL/eBMdeXbvg/nWgw8cfQiTzN3ttledDg1HTRdx6fvjAxee
         lg9tqr011r6N1J8LWCHlsQ4XF3bz+0zdetqoexzV7av0dXcSWTBzYRvKMgFj21DGB48i
         IHwppBlCkOU3SXFPIXXVX+1zwHhlWNoSKlF5M3p4/Qv8YTl3ch0hUp/pNX0TPZtnr5A8
         VXw5CaE5ySK8yzfgFUM4dR2TVEvoT0zEd64hZxMcoJC+iyyk4rww0yM417dRKQTA7X2H
         VcNixhL+euP+ruNUzXCt3qmgp9uso9QdUtpV2PdVN+PuWsZFi2ZoebQI5Gm99PBkuxKs
         uVsA==
X-Forwarded-Encrypted: i=1; AL+hErFTWQuS23LFmJ6voHaNsDWfcgSyBfFSEcTRpgbzn5tL5odmwxYYo8EkqNEoTrJcuZ2dREPXsA==@lists.infradead.org
X-Gm-Message-State: APuU4Z9JYgBsuY6xC6caU8D/BnRVbq2qg6rjLH2SsMaOjOUvxk1WFqNf
	NIJKorXIV2VqShH91sANBMWXZqXhrgaUYDiLml8p5UTz59aXnuBP+d9GOAgX5qhHFFJ3cz/6jsq
	8EizUY2aIoBrpjD8=
X-Gm-Gg: AZFdTZdV3KT8wKm6XFTBpxBeSNHg8UI390E0duvI2wf8Kt6vkSK7CxQ47MeMRTo8fW8
	+A1fDe1iH89y+g/OHWAKEwni5P3Y07GFRGeAwotmne5s6j/1VitgG99e9mwAwD2y7/Ju7tJIpCd
	NihNRIYRMcb4+F1i+2AGMkR7mfp6J6fxiomBo9kRM/X/I+/sCFprdaGNyc0+Zo149dtTfH1N0UM
	f79/OcjBoVzGdqr/yR7TufcdI1I/vD1Xhl7v5vMeuM1LvwNdpf/Xwnhr4GL0V+lIqDX6WfCSfyV
	eIBghb0YNOxqG8VtsgbuZkXcg4JATCVaFJvMBKZaeAEBcozd7ojfRywvM2bSYY9BcAJUKheubRm
	UFTnkEXdWsINILE4UlLH4znDLePnMxvzinzdqHEXpnrJt1mXcax+7y7BKbNQZNIVcPxOrbZKk21
	Lxwt7L/b9E5LrKY572Lrg1aI7KH/2joqxuKmFo2sHSlv35QjsTGJ7vC2DHwwMOmkYNvxkzuSJwf
	YCO+FfF1cBZc0iUC/jAuPEoWQk0o4zDihIc204N5NIXaIU7XXZV0bP0WcbtZTCFMD6EqxtXc/ec
	TqQLpz593wGxJkdsnC0uqclDfsyjCnW6uNadDYCm0ARhwdAKPIEeG9U4MPxyaJ1BRqu6rsqxOVj
	Lwfuzuwf3zuRwJwAvAsjqF3fs8AK+T8WjuEW6t6uxzSaFVBw2Vb+ldOHZAAIzwGz8IDkgQCtnfm
	ew6Fksnj20hu+iupzFW2VZuazmDJ8CI2/GAdgBQaQgd4zBFQnqULND/hX72SIXS4sGNsllOHq+b
	ZqRxCYOSrF2lepiTLMq/f0tkwM9jkuVCGl1YqZMzSU5
X-Received: by 2002:a05:690c:c9b:b0:8b5:1085:bb81 with SMTP id 00721157ae682-8b5204981bemr120257707b3.51.1796012368234;
        Sun, 29 Nov 2026 20:19:28 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b520ca0cf8sm121411237b3.29.2026.11.29.20.19.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 20:19:27 -0800 (PST)
Date: Sun, 29 Nov 2026 20:19:25 -0800
Message-ID: <a8ad9cbfe08caa2005a25ca50985ec6723e38fc8.1796006500.git.chris@chrisdown.name>
In-Reply-To: <cover.1796006500.git.chris@chrisdown.name>
References: <cover.1796006500.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 1/2] kho: count bootmem in zoneinfo's cma after a KHO kexec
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
X-CRM114-CacheID: sfid-20261129_201929_520760_2AE9B083 
X-CRM114-Status: GOOD (  16.36  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On a cold boot, kho_init() releases bootmem to the buddy allocator with
init_cma_reserved_pageblock(), which adds each pageblock to
zone->cma_pages.

A KHO boot takes a different path, because bootmem isn't reserved in
memblock:

1. kho_bootmem_migratetype() makes its pageblocks MIGRATE_CMA during
   memmap init.
2. memblock_free_all() releases the free pages.
3. kho_init() bypasses bootmem initialisation.

Nothing adds bootmem to zone->cma_pages, so the cma line in
/proc/zoneinfo goes to 0 after a KHO kexec, even though the memory is
still MIGRATE_CMA and its free pages are still counted in CmaFree. For
example, with 4 GiB over two nodes and kho_bootmem=32M,512M,256M, in
pages:

                     cold boot   after KHO kexec
    Node 0, DMA32        65536                 0
    Node 1, DMA32         8192                 0
    Node 1, Normal      196608                 0

zone->cma_pages is also what the auto-movable memory onlining policy
treats as movable memory, so after a KHO kexec it counts bootmem as
kernel memory instead.

Let's count the MIGRATE_CMA pageblocks in bootmem from kho_init() on a
KHO boot. With this applied, the cma line after a KHO kexec matches the
cold boot:

                     cold boot   after KHO kexec
    Node 0, DMA32        65536             65536
    Node 1, DMA32         8192              8192
    Node 1, Normal      196608            196608

You might wonder why we don't count pageblocks as they are made
MIGRATE_CMA in pageblock_migratetype_init_range() and
__init_deferred_page(). The reason is that, with deferred struct page
init, __init_deferred_page() makes bootmem MIGRATE_CMA on a cold boot
too, where init_cma_reserved_pageblock() then counts it again.
deferred_free_pages() also runs in several padata threads at once, which
would race on the counter.

Fixes: c609c144b0e8 ("kexec: add KHO parsing support")
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/liveupdate/kho_core.c | 37 ++++++++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
index bbc0a0ac682b..ac9f101b00b8 100644
--- a/kernel/liveupdate/kho_core.c
+++ b/kernel/liveupdate/kho_core.c
@@ -1860,12 +1860,49 @@ static int __init kho_kexec_metadata_init(const void *fdt)
 	return err;
 }
 
+static int __init kho_cma_area_intersects(struct cma *cma, void *data)
+{
+	phys_addr_t start = *(phys_addr_t *)data;
+
+	return cma_intersects(cma, start,
+			      start + pageblock_nr_pages * PAGE_SIZE - 1);
+}
+
+static void __init kho_account_incoming_bootmem(void)
+{
+	for (int i = 0; i < kho_bootmem_cnt; i++) {
+		unsigned long base_pfn = PHYS_PFN(kho_bootmem[i].addr);
+		unsigned long count = kho_bootmem[i].size >> PAGE_SHIFT;
+		unsigned long pfn;
+
+		for (pfn = base_pfn; pfn < base_pfn + count;
+		     pfn += pageblock_nr_pages) {
+			struct page *page = pfn_to_page(pfn);
+			phys_addr_t start = PFN_PHYS(pfn);
+
+			if (!is_migrate_cma_page(page))
+				continue;
+			/*
+			 * A KHO boot can reserve CMA areas inside bootmem, and
+			 * those are already counted as part of their CMA area.
+			 */
+			if (cma_for_each_area(kho_cma_area_intersects, &start))
+				continue;
+
+			page_zone(page)->cma_pages += pageblock_nr_pages;
+		}
+	}
+}
+
 static __init int kho_init(void)
 {
 	struct kho_radix_tree *tree = &kho_out.radix_tree;
 	const void *fdt = kho_get_fdt();
 	int err = 0;
 
+	if (is_kho_boot())
+		kho_account_incoming_bootmem();
+
 	if (!kho_enable)
 		return 0;
 
-- 
2.56.1


