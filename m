Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3402606A32D
	for <kexec@archiver.kernel.org>; Tue,  8 Dec 2026 02:51:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mBSZ2eX5;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w42Q9Oj2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PVjCV5oykzsIMcgSWFAsGQFYmzyPz2B20ED1sYdHTJ8=; b=mBSZ2eX5rf1POB
	yp+Z4CObjua3dUHJKdGtweyxN/QsfGIe+Vd2FJNnmC4dApm5CA+mYm6urCf9k02WGScaea1nQyvQW
	SJtnXW/77faRyXJ9todA7pYiV0hSEkWWf+2G1OlEE92CcdF64K2PouS1ZeOqvIphVa10M72EXJYWB
	lmIyP78Eiv8KJ26+0j/qlQ2Z19m9PZvErfF6dJ5Hp95+pcVMF8PBbwVpf8oOqSDkFxPp/btmKJYP9
	7pYuxJVEoQaA0IJzZ4opY9Lcjt+98osFz03DBOXmn/h+34fn3w4K7c64o6Ce5IauolLyPnICHSjFD
	qYdsc5E+/CoGds/uA6Uw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xalIG-000000081yx-2mGE;
	Tue, 08 Dec 2026 02:51:04 +0000
Received: from mail-pj2-x06.google.com ([2607:f8b0:4864:39::6])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xalI9-000000081qB-11VQ
	for kexec@lists.infradead.org;
	Tue, 08 Dec 2026 02:51:03 +0000
Received: by mail-pj2-x06.google.com with SMTP id 98e67ed59e1d1-3b4be95e0aeso875790a91.1
        for <kexec@lists.infradead.org>; Mon, 07 Dec 2026 18:50:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698256; x=1797303056; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PVjCV5oykzsIMcgSWFAsGQFYmzyPz2B20ED1sYdHTJ8=;
        b=w42Q9Oj2rtrsJ9RexKgRqSY0YEKFPgn+X9KMeIDQUNn8HmiP9yr/ZZgISU+Gzl4lIE
         x8aMKemY/P9IXO7YlCNggapaPF7i0HHo14esr8TPMTdVjozI8qALHNEJoEm17es3wVKF
         7g+ACVqgM5OLZlUdSdBORI9yjFykOss0lyON7mwOAnPmHttxM1lLCbg8wvL00DekGkx/
         KkmCWRp7fPXJwzoJrmA1VqorYZ3YX+Y85IXAVndjmTfJKsOf5UruZwGbhYAoBMgW/oHd
         6UM73xPVY5+cHBhgujATSJApitdl+u/D/a2sS5CPDTnvawVaIKTso9MeL5pBe68tww65
         5PGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698256; x=1797303056;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PVjCV5oykzsIMcgSWFAsGQFYmzyPz2B20ED1sYdHTJ8=;
        b=rRkhfVwQ5cQDxtM68HXm8ul1m28rbht/7/UaYKfMH2SdqptQo8O6Nh+NsBPB6zUXZ2
         xuseVRs4gpP81m95hiABvkJic64cKkuNOu2JaIZK81ylK/hqr2YP58u1OHIUIlP/fT8D
         PTrigu0tLyv7ZYcYqpaso0HEVP06QxSLxwNnbabeAPswBybxvFyetnRdZ6Ht6e+/IMFz
         N6WBfU04S3ZdVnMlqHmQpvuSrSyvLTEQjQIkRVet3RfuXiOAy5zc/VjrcywP4GC1EoS2
         3xjsUt3WPRK2lxkoLWo9OrPQSzNfWulpu7Tq5ff/iCX36ASHvfTjdnmlUjiClkIzS9ik
         1dmQ==
X-Forwarded-Encrypted: i=1; AL+hErEHXzs5O9Wgkz2L5KOHxg3XRkQIvCz8L4Dx3by4w4Y/QIyLUoD0pVUrK5wWflDJzcXZARr6SQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uFzXfjMkKZ1QPRdrt2H2ZZgf9qpTg/a9XjU8WXpPCE2gsDtoiTO
	PAzeheU8kLIACtVcjf9YQt39LTPAsE2NJ+1SbJE2IcfPRDzVmj1Qt6+c
X-Gm-Gg: AZFdTZfP23fFktFr0C0L9WeYwR8rE71mWmcGL+jo83coRary4tQalRPuvHv8LGSZLJB
	H0WfCZesuO4Atp05PKL9sbIHiu713DIa2k2mbKjMLgrhQHDN6ZbGnmzXPGlrpcwBm1tHI1y1qhv
	Soye8Yi+R/0qecIm1qP+o/2RFD4DKEpyeYCCciZjC+MaUEcgw54w+Orfd2vMbUTK1eKR8FKyp2b
	wXQ6vfm34tPt3/WugwYyFPaV8DDhBWFQUaK5zwx+twkGlKatH3MsVn/2Xx438D3GW+YYZdmdJk8
	Ndg6cP0IAJXqS5zcW8tzv3rikLnEEfdzlwFOqasWEHWmn5r3cKDCjnwxWLSj6jOnN50F4FC8rwI
	jFcJZ1lEYXTp7Nz9JpT/mW5va17ASoFgwsj6Y5vZWW05Vqq70w8moB3WUZyekkHcNq/sZzqaV3I
	trdtGdIxai1BDulEc7D+iLFJqu+JuXOh9AFC/3Nauzkfg0Ecn71mjUie/154dRhnrvJvqL2noWI
	1UJRHbsFrKYJomkYFiKvjTSKsiONWkaqELCZdg9Br5dn2absfSyGPDn+xrrFmsmHmHnnEgV8LBw
	p7bKn1KP+mOd3OcCJZYb9IC2T/EDbSNYfCVsnDic3pIITPB94DF7lE687ZALOxls
X-Received: by 2002:a17:90b:384e:b0:3ae:a531:4e73 with SMTP id 98e67ed59e1d1-3b5e054f0c4mr11985361a91.7.1796698255541;
        Mon, 07 Dec 2026 18:50:55 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f5d9b82sm648721a91.1.2026.12.07.18.50.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:50:53 -0800 (PST)
From: Wandun Chen <chenwandun1@gmail.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	robh@kernel.org,
	baoquan.he@linux.dev,
	rppt@kernel.org,
	m.szyprowski@samsung.com
Cc: catalin.marinas@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	chenhuacai@kernel.org,
	kernel@xen0n.name,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org,
	hpa@zytor.com,
	saravanak@kernel.org,
	akpm@linux-foundation.org,
	pasha.tatashin@soleen.com,
	pratyush@kernel.org,
	ruirui.yang@linux.dev,
	robin.murphy@arm.com,
	ruanjinjie@huawei.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	iommu@lists.linux.dev
Subject: [PATCH v11 5/8] memblock: introduce MEMBLOCK_NODUMP flag
Date: Tue,  8 Dec 2026 10:49:29 +0800
Message-ID: <20261208024932.2843062-6-chenwandun1@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208024932.2843062-1-chenwandun1@gmail.com>
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_185057_299570_6D93A23C 
X-CRM114-Status: GOOD (  12.48  )
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wandun Chen <chenwandun@lixiang.com>

Add MEMBLOCK_NODUMP to mark regions that should be excluded from
kdump vmcores.

The flag is meant for reserved memory that carries no data useful for
crash analysis. Reusable reserved regions such as CMA may hold useful
data, so these regions must not be marked MEMBLOCK_NODUMP. Subsequent
patches wire this up for /reserved-memory entries.

Suggested-by: Rob Herring <robh@kernel.org>
Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
Tested-by: Meijing Zhao <zhaomeijing@lixiang.com>
Reviewed-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 include/linux/memblock.h |  9 +++++++++
 mm/memblock.c            | 16 ++++++++++++++++
 2 files changed, 25 insertions(+)

diff --git a/include/linux/memblock.h b/include/linux/memblock.h
index 40e6e0aa2f8d..67dbcfda6f49 100644
--- a/include/linux/memblock.h
+++ b/include/linux/memblock.h
@@ -52,6 +52,8 @@ extern unsigned long long max_possible_pfn;
  * know is good to use. It is the only memory that allocations may happen from
  * in this phase.
  * @MEMBLOCK_RSRV_HUGETLB: memory is reserved for hugetlb pages
+ * @MEMBLOCK_NODUMP: exclude from kdump vmcore. It carries no data useful
+ * for crash analysis (e.g. firmware carveouts).
  */
 enum memblock_flags {
 	MEMBLOCK_NONE		= 0x0,	/* No special request */
@@ -63,6 +65,7 @@ enum memblock_flags {
 	MEMBLOCK_RSRV_KERN	= 0x20,	/* memory reserved for kernel use */
 	MEMBLOCK_KHO_NOPRSRV	= 0x40,	/* memory with no KHO preservations */
 	MEMBLOCK_RSRV_HUGETLB	= 0x80, /* memory reserved for hugetlb pages */
+	MEMBLOCK_NODUMP		= 0x100,/* exclude from kdump vmcore */
 };
 
 /**
@@ -160,6 +163,7 @@ int memblock_reserved_mark_noinit(phys_addr_t base, phys_addr_t size);
 int memblock_reserved_mark_kern(phys_addr_t base, phys_addr_t size);
 int memblock_mark_kho_noprsrv(phys_addr_t base, phys_addr_t size);
 int memblock_clear_kho_noprsrv(phys_addr_t base, phys_addr_t size);
+int memblock_mark_nodump(phys_addr_t base, phys_addr_t size);
 
 void memblock_free(void *ptr, size_t size);
 
@@ -305,6 +309,11 @@ static inline bool memblock_is_kho_noprsrv(struct memblock_region *m)
 	return m->flags & MEMBLOCK_KHO_NOPRSRV;
 }
 
+static inline bool memblock_is_nodump(struct memblock_region *m)
+{
+	return m->flags & MEMBLOCK_NODUMP;
+}
+
 int memblock_search_pfn_nid(unsigned long pfn, unsigned long *start_pfn,
 			    unsigned long  *end_pfn);
 void __next_mem_pfn_range(int *idx, int nid, unsigned long *out_start_pfn,
diff --git a/mm/memblock.c b/mm/memblock.c
index 0f466fcfc719..e3ee7f60ec97 100644
--- a/mm/memblock.c
+++ b/mm/memblock.c
@@ -1221,6 +1221,21 @@ __init int memblock_clear_kho_noprsrv(phys_addr_t base, phys_addr_t size)
 				    MEMBLOCK_KHO_NOPRSRV);
 }
 
+/**
+ * memblock_mark_nodump - Mark a memory region with flag MEMBLOCK_NODUMP.
+ * @base: the base phys addr of the region
+ * @size: the size of the region
+ *
+ * Mark the region as not to be included in crash dumps.
+ *
+ * Return: 0 on success, -errno on failure.
+ */
+int __init_memblock memblock_mark_nodump(phys_addr_t base, phys_addr_t size)
+{
+	return memblock_setclr_flag(&memblock.memory, base, size, 1,
+				    MEMBLOCK_NODUMP);
+}
+
 static bool should_skip_region(struct memblock_type *type,
 			       struct memblock_region *m,
 			       int nid, int flags)
@@ -2864,6 +2879,7 @@ static const char * const flagname[] = {
 	[ilog2(MEMBLOCK_RSRV_KERN)] = "RSV_KERN",
 	[ilog2(MEMBLOCK_KHO_NOPRSRV)] = "KHO_NOPRSRV",
 	[ilog2(MEMBLOCK_RSRV_HUGETLB)] = "RSV_HUGETLB",
+	[ilog2(MEMBLOCK_NODUMP)] = "NODUMP",
 };
 
 static int memblock_debug_show(struct seq_file *m, void *private)
-- 
2.43.0


