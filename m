Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0BEB606A32D
	for <kexec@archiver.kernel.org>; Tue,  8 Dec 2026 21:11:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ET6J6dzR;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ch1Ue9xS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:Cc
	:To:Subject:From:References:In-Reply-To:Message-ID:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9Vq3mafGfQ7GKoachq+W65p/Heqg7rnvHNaHdkto5mA=; b=ET6J6dzR11/JNTzNIj3xJJ3wm5
	NnhmN0lLhjbZleleh0rUUT+MHoMof9xIHyIWtslrhie1PPqkkDPxZGMqHUVoqwSKoZG0SW2MqkFiV
	jbMDHyaAfSo/SpCaKtn5SBoTs9lnu+a2blBrU0okmSFTPZzNbAsg7VlcOdfK3DUvu51RFTmXP0no2
	WE8Q79a3ksSsBDmJG/BTFE6p/qQG5P8LQdAwS/sAOprMDXzVpDZVUdpPDcxANvbMCbl4UcGGJsJrd
	l8zsB+dGnEjZaTwvKu+1iR4SN4HG285ptyldMa483cgBFJj0ERiS3Rg7Z6JySRprPLv8UaBGYB7wz
	RtjOdVQQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2TL-0000000AMxf-32XR;
	Tue, 08 Dec 2026 21:11:39 +0000
Received: from mail-yx1-xb131.google.com ([2607:f8b0:4864:20::b131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2Sb-0000000AMk4-1Ghr
	for kexec@lists.infradead.org;
	Tue, 08 Dec 2026 21:11:00 +0000
Received: by mail-yx1-xb131.google.com with SMTP id 956f58d0204a3-677bc4704cbso74442d50.0
        for <kexec@lists.infradead.org>; Tue, 08 Dec 2026 13:10:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796764252; x=1797369052; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9Vq3mafGfQ7GKoachq+W65p/Heqg7rnvHNaHdkto5mA=;
        b=ch1Ue9xSmNPJN+YQ+TDdoG+Dxmd6dr2Ae59h3d3reDbIu1B+A+h1ANC8PmmHcxSSHn
         Si5kUbiCJkS76TLPnd2x137EFsRAtSFnqLtU6szxj1VQAhKapUtsKQIDU96pjsKHZPKN
         qnj7UkZMnwbecvVyM/0Uoz9oc/utuaSShAAAA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796764252; x=1797369052;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Vq3mafGfQ7GKoachq+W65p/Heqg7rnvHNaHdkto5mA=;
        b=KpXX++eFV4AnX2nFzOx0s4btAiAgOxZjIE7uugEwc8adHeokvWqi6ZZMUhrbTqzK2d
         T7s8o3Qkdemm/1lK1ga95FUoyWuCNCgKK3bpnjQYK2E9ZlhzQrz0iRfBMypbYZxwEqf6
         n8XP4Ys0SByB6T1c8UDfaBWyx5GG+b6of25d1ZYKGefarymmewHiWG7E2V743gJpaMRK
         n23jnKxpXhsd99T73fCntdq3HM+f6nFQ61N+8lT8IK0Rt65MoS06hq43tGoaUDx09Z5s
         q9Ikc6hV+Sle02zG7rkJAqzqOsRdmnPlhMzCr2l4JOEE1jBWcx/cRPtCRalRB7l/53p6
         7OHA==
X-Forwarded-Encrypted: i=1; AL+hErH+LcZKwjUl1IlB+zxX79aluPHD+BFWeBpLyQPePhgcHUN78/nNupzyJh+Zjh/EEQz8C+cbHA==@lists.infradead.org
X-Gm-Message-State: AB4q+uHvxymgC98nDEfmFxQC+oBMn1crJf0V5EnVSyoCu6GPq+l8kQz8
	jBur7QewrKmA9sh43su/4XPgJcIVNthNVnDoqmDdzElkqKw58zcMx9z3InmRCiJndNI=
X-Gm-Gg: AZFdTZesIdfSvsn/ozY9ZG0RiQ+zQEmT8hUJn0xyyWp8IujSjAg3iRobF04P0d2qQ1x
	HInDT2sWnyVL35gclHVTJrDJv2YUeKwbWayJK/fCYsHCEKavoei86sf/vaIDnRXb1Plxp/GZQ4Q
	r/0f7dMQdU8Maxtp3JFeqy4kI7O7QH8GWcDDZxgvg/bxokQSWoV0fqFKqulr69hld1jC8dVgIA6
	19kaCI9mckiIvXh4XvEytFcqmwQ7Dyj0Qeu8sZJ/+fIeoI+MQpZseuy0i+ZcmQCcH/r/Fe4dW6d
	K/Obt9NW3gQ20JjwQ4eZ9BWrdWr8NEAN+QvyKVEcgQypjbSYlY7Lc6gipaDNGNxRkny9ZiXSqsN
	gxmGXLUEsQgrkV1X9AKL2vMAXn88zmK5I8wqbhyWdBFOgo6bIH6qhkvzIooVawtt+jUM0/CuE/I
	9qMqW92kWRUhjTfKfIIT65aow1YctAFDzScOTz2+xX4Z3BUl3KsgMxp5y8OrqSOLI/SKdLFmN4z
	c1zy/L9HkvS9TQQV3i888+rtO0++x0oSvG2SFdjKTma2FJrfaFISY4oeMxKk2v2oIWc/vj3Y4uo
	IO6I22zmebGOPAZ4saSCGUHTgYmWsPirQuAAyT2oeUarx2MqA44zOGPLuOHqXFThaiEn559brz2
	4HkP/vpu/SxvIAznyUBg6TZePoQQmpAFTlTecy7FbbNFSzwHKoolr80QwQpZCaR0n9qaP9L4WkS
	oRl4Kc1hfHfwis5eAcy+JkVN62vCZm5jhVO+SMghbENMSWJc1xfKqHvFXZ+nkYAnwHNwwcRC+Ze
	BWC4x/LrOAWkD0k+Vg=
X-Received: by 2002:a05:690e:190d:b0:67c:11e0:564d with SMTP id 956f58d0204a3-6802d973edemr160303d50.14.1796764251866;
        Tue, 08 Dec 2026 13:10:51 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366aeadasm1227917b3.26.2026.12.08.13.10.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:10:51 -0800 (PST)
Date: Tue, 08 Dec 2026 16:10:48 -0500
Message-ID: <214637e4acde19c22a6e26139f0bda7265650f69.1796764025.git.chris@chrisdown.name>
In-Reply-To: <cover.1796764025.git.chris@chrisdown.name>
References: <cover.1796764025.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [RFC PATCH v2 1/3] mm/cma: honour memblock flags in multi-range
 search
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
    kernel-team@meta.com,
    sashiko-bot@kernel.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_131053_384750_851D0908 
X-CRM114-Status: GOOD (  17.09  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
Signed-off-by: Suseendran Bhaskaran <suseendranb@google.com>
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


