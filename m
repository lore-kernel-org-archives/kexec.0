Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B3F5606A325
	for <kexec@archiver.kernel.org>; Sun, 29 Nov 2026 05:01:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1QwMHcMf;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Sm8YJyAL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:Cc
	:To:Subject:From:References:In-Reply-To:Message-ID:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=z9Ys2AJzkV9jdJvTkCF9uONLsemers68zWPXzBvS7nA=; b=1QwMHcMfUGS8HL3uNMymz+r7Z9
	OMxZQHRRNyj7x+OqUDtkrlKbuwvjZ3VWDOTggkqA9u9NmNX7Kn4TIGTLjznw4gyB8jE17GbQtUMyE
	vN07a9fTouCRROgeX3savKF8NHce4bBsptiM4amwg5PTdapyLd763HIHXPUeylcuU7i9Rcnj7fI4R
	OnUo+8W04i9xN2+kd65RlbCd+nfUJwRcQY4LZ5AuRU4oK0gb6fkfTxMGRaULqUDx6FAPa8r6S64U3
	rwnKyjuyz2lRknqwQ5nF0ODVAjXTOuSM6ad1XoTD71Ltgn/dPgZoVTAdEO5OTNvCm+xpagUMNQxY+
	KtMQ8HfQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXX31-00000001aPx-1Cjn;
	Sun, 29 Nov 2026 05:01:59 +0000
Received: from mail-yx1-xb12e.google.com ([2607:f8b0:4864:20::b12e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXX2w-00000001aP6-1Ete
	for kexec@lists.infradead.org;
	Sun, 29 Nov 2026 05:01:55 +0000
Received: by mail-yx1-xb12e.google.com with SMTP id 956f58d0204a3-67db763cec7so9381256d50.1
        for <kexec@lists.infradead.org>; Sat, 28 Nov 2026 21:01:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795928513; x=1796533313; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=z9Ys2AJzkV9jdJvTkCF9uONLsemers68zWPXzBvS7nA=;
        b=Sm8YJyAL8FFwDoKUdG9HlD11HScCPaXI79+873n7nWr8QReXHYy+nCwySxeafuuHH2
         4SnjRXJdOUtwaEkDzu1Ay5wvuN/71YbJY0L7wi1pYZ9PflfJ1Ifl+Doi+iK4Rif6Y8m5
         e7PH2E3oE3nb0w1WeLaNVVNu0O1nux97lEECU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795928513; x=1796533313;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z9Ys2AJzkV9jdJvTkCF9uONLsemers68zWPXzBvS7nA=;
        b=RGyAfbo9m04C3QVU8k/QlYFCBrPL9BL2/N792bvL1FYqhEHykDihFosbeKSeEIX1EQ
         ZT5hdxsHrXJvGJ/IOj35e436MlHOeGXKXa6ce63x+uGGP7ibWBoTrcG8zK/QOd8xc+aU
         QnWJ+6vbzZ6KMIO+RKgaqdkn924197JiDqfcegHwvGC/KNQ1OcaViIvCGKqQKowOIr6u
         qdkuC6rOHrQrjzWom8kPwKKYOWK4pio6Gn1brhja736/mO2+vPYIPSwu5sLgzKIkHj25
         A9QXPt90kvoLs7UsVcwU5e6Mom/hAffImdxqhW2vUmp6Awupxa+kkca58fj6lIuhJLYB
         RI3w==
X-Forwarded-Encrypted: i=1; AL+hErEhaa5TixxV7yiOoIj1Gm7fSwOQUJ7Z868kAIKJ7diFyAybtjn9ELSGYIu28XM9u+XWn4tC6Q==@lists.infradead.org
X-Gm-Message-State: APuU4Z8pVB7pyWspIfknjxWcCyCjqrHaXiVPB5rXqfkwnMKUsJhaWDhu
	+/KoS1p4uVchD9ZuGZcNzsMLSSt4UYHP+V/qVBipaENx+7ShPZDwbER+sSt25iHHTwo=
X-Gm-Gg: AZFdTZcjH0iQ4jw5dfr7V6dfB2l8qqhZfP6HlrAiKsgJYefRLTV6ZlcXhoq4xF/cfci
	KpkC3qjhnanlnYQWxDMJ8aDWhNQwnKkvWlEKp92MfIxJiU+DVA9deYgZlctJE4bgTuB3h1XgVM4
	/qdDtUlLEb64KDUhmiUjrku+kralpxw/swszC5aVZJq2zWM8RYAoI4AvbcTlCkiq1vDDHV7Rh3v
	1HkdQdoi1G11awrjRcP4JULOUJX80mqQdXUvhvPZYC2SlT21oiAxykBNFTVMk7APIgoAF1COpje
	55VfYUcK9xyr7MzGWuDh2w5mBhmab4YOEtQip4dvU6gGzDMrZkui4RtrL3zGT8WTDOCZqzJPZZB
	CjO+OGKJmLGk27mmEDryCtvknAUtlZBjwDfahMJDRS23rwl0qB/cRyr7/wZRddYdBI6h+K/0q4L
	/jp7dpXDih4bXo5A298Ib54Kpy8r2wwAFbtunqUMqKZtunHBJwCzEG+E1MYQfUMSVZdooBCWJwt
	GV9WPJNxZowWCMKZlPN4R87nvZUR1ZeYUeqHepuhkFqK7d9CnGVGIWNSo2ZjazG3nVlwUqUXnpg
	1Wrub+8Jza7iltwCVn0scJ16xNZorcBMZghroK9f7K51GtL0mREWq4vXS2ixV+DB/XURPdT0zmx
	1hM6+RiAjc+Il0jkGg44A8mI0WUm2WMDzKyEAuy2tmcu9yiL32XvSrr1AIokuqjK3lX7EAd9IZe
	Nc5SwjRPNkY0+pFOkMAS5CqzeBnBbSeZHHPBzHM9R9wHxipgeChEBwwZPt9VFDb/h6UZbE/Lm7H
	ovfq9ZQlmL6p1FeQWMpJm8=
X-Received: by 2002:a05:690e:419a:b0:67d:c1a6:1d25 with SMTP id 956f58d0204a3-67df44dad7amr7734979d50.116.1795928512995;
        Sat, 28 Nov 2026 21:01:52 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5203325adsm113989937b3.37.2026.11.28.21.01.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 21:01:51 -0800 (PST)
Date: Sat, 28 Nov 2026 21:01:48 -0800
Message-ID: <435620830fafd0b7458b583485967cdbbb848d3f.1795928397.git.chris@chrisdown.name>
In-Reply-To: <cover.1795928397.git.chris@chrisdown.name>
References: <cover.1795928397.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 1/2] kho: count bootmem in zoneinfo's cma after a KHO kexec
To: Mike Rapoport <rppt@kernel.org>,
    Pasha Tatashin <pasha.tatashin@soleen.com>,
    Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>,
    kexec@lists.infradead.org,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    David Hildenbrand <david@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_210154_343144_76FDAC75 
X-CRM114-Status: GOOD (  14.93  )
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
	autolearn=unavailable autolearn_force=no version=4.0.1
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
3. kho_init() returns before it gets to the bootmem loop.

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
KHO boot.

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
 kernel/liveupdate/kexec_handover.c | 33 ++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/kernel/liveupdate/kexec_handover.c b/kernel/liveupdate/kexec_handover.c
index 38e65d210cb9..7cc87338df24 100644
--- a/kernel/liveupdate/kexec_handover.c
+++ b/kernel/liveupdate/kexec_handover.c
@@ -1860,12 +1860,45 @@ static int __init kho_kexec_metadata_init(const void *fdt)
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


