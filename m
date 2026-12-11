Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF46E606A327
	for <kexec@archiver.kernel.org>; Fri, 11 Dec 2026 05:18:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=g9UsKzce;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=qQeDdWC3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:Cc
	:To:Subject:From:Message-ID:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=+9PVIuASUqWrvTazSQWdqUZ+eM0y3DyDPHmYQN2VGmc=; b=g9UsKzce6bcqPUgYslyMxUYs3a
	lA5JdxHbogPmJrB8toS6hW1Qi0xIbEIoTAih5/KKRqR2UWpoxOYL1++1Aev+DNU7IWzddF+yfoRwE
	tsu3gmXIqiDskLuCfKcaGECi35izB30uFtRA9bCEq4s0MIET2coLlcvUgUwGtnYrAtm701Ff13a5k
	/ZA6GQdPuthF6gUEIn6J5cniYfiVa7bG/uT0X9POgGeSAj+WUkhRjim/TY22yGXAAPWxHvdI1nmkl
	vWobfLix/tr0JN+d++ccNRId7mF2hCnd3sDVVH2WJ5bsa4NS0+JAF7VqAmFdDArP63rZCttJpIxsE
	YR1xTmRA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbt1w-0000000HJkB-1Rob;
	Fri, 11 Dec 2026 05:18:52 +0000
Received: from mail-yw1-x1130.google.com ([2607:f8b0:4864:20::1130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbt1u-0000000HJjq-0PKc
	for kexec@lists.infradead.org;
	Fri, 11 Dec 2026 05:18:51 +0000
Received: by mail-yw1-x1130.google.com with SMTP id 00721157ae682-8b10d24345dso4942167b3.3
        for <kexec@lists.infradead.org>; Thu, 10 Dec 2026 21:18:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796966328; x=1797571128; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+9PVIuASUqWrvTazSQWdqUZ+eM0y3DyDPHmYQN2VGmc=;
        b=qQeDdWC36HOc8zRgLA74Er+zOnMok8gekOOl6SC4mqdsGKQSReRw2XeVsYqGAuqIzT
         ei670Ilu5A2YhhCjN3Xt80PH+ytiAEj+ttQHQ9wumQvScgJJoOZWMngQGBUyPzR+PtAo
         t2y8JE0QpzTx9iWq+Xshjf/q0cRng49d0TGCM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796966328; x=1797571128;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+9PVIuASUqWrvTazSQWdqUZ+eM0y3DyDPHmYQN2VGmc=;
        b=ctpp3zfICPOomAohgyGot0iMxQ1rJzD+TNP0Ng0RAZqRbw+45MTtneIbBPBHu8t3cv
         QyWWu7Fx/yArnKGnC20PDZQ9ZOmcGWuAQVYfwb4WXrbYepV9rsk2PH229AOIhuUdwurk
         zGP0W6Wq9N0XfoaR2A8XHwcUpuHcCPCPn+Y6/m5Nfce3I2bQQeDmTDr+QVzyTlDSnioF
         YwBYRW6sc5+z4wZHxoSY0oO75IAYVgk7LoQvmctE+PfLlr/XRCYoGIzDLPNY919LB1N9
         Q1AH7P5v/42bOfLKDSoEMEd3vxL5QhRFTOjx5BcU0QIh2MC3EOTkrdxnxSEBTxEr5zgr
         CHWg==
X-Forwarded-Encrypted: i=1; AL+hErG6k3bg/tZkOUdgvGCn8+P+a5UzRlqFzIZJhx4o5/NMfr+fr7YEha/9nmxJ4SgdTFpBuh4XAQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z+0cLEhIoPvlnI/BRQ3gw711GO5Awz/PcMGWSe+vll4jNJx50zL
	Zs4pHAyOiAJv+jLdZQ2h7hbXI+ofjPainFokmym6V68AQZTG9UUH9yBFGtSGsTyo5TA=
X-Gm-Gg: AZFdTZduYcvK1/PoRBywvRa8eq4YsZPftQxr2XQppq/FLvZz361sqwujFA2eWvtFRCf
	mr/gn7bApbVVUkJb1Xor+9OqRk9SH8eWiAqkmAUhVYF2gWGHfkcXHhgLBc4Jm7m7WulyQFVrvpo
	yHFRAOAtGtWgWsdRsQhDnrHs+N0Mn1z0PI9RkSUDZcYNojay9h1c+wXvgVKl3vb0DilO73bXHyM
	XfkuxDOdqxa4kMhSv/vUQx+ScJxI0FjXe5IQ9DLmShCFGltxPHWqd0l9j5NtVTrVPV3iSe/xz0J
	stf6RbQQRITgMktj/p4jhVBD5NJQs2fPsjPTKoPK2ROJj3lHLG5KlnjAuab1FZLhnV4aAoLeQkq
	X2GXBFSGCoYAJc8PtDrxUOoKB0+z8KJwsugGo7mSwmmA20xGMBBjteEPTvAxDnhC/Tn+t7pSo8E
	9koAEKa5jmIPM6dGKlZ1YuN4Yyi/X6mSyM/6hKmF/DdgCRiDo0jOG8n3nlpxghwbyziYAWKokDB
	78gN0PNmYOA+u+5oIxkwWdAOoXxtepXzSC0IifjLQ9L00AO2aUeBiXhe71HUWrokkOPEwt+3b5d
	ZB3VB+hROxnixHKMIt5Aug+WKCjlfejjwjXXC0IevwuPnZAMj7rkYONYtaDFCZaMzbQhuykTeCf
	LxiuWEZZDiqOIHXn60sOIFulzcgWHWDx30EYaJq9SRDba/FPDnsZod3EoWp9eT+BQPh9Moz146/
	qqbozmyUW+wWCbwzN1GGzr8cB7eKOm4JkJcllK56muRcEE/6MTfT5IQFLk5E1hXYA7QlbaED+hG
	s5y1jPiZZVngdahojo=
X-Received: by 2002:a05:690c:60c4:b0:8b7:5eb7:973f with SMTP id 00721157ae682-8b75eb7988emr10346577b3.29.1796966328345;
        Thu, 10 Dec 2026 21:18:48 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ebf019csm5995577b3.33.2026.12.10.21.18.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 21:18:47 -0800 (PST)
Date: Fri, 11 Dec 2026 00:18:45 -0500
Message-ID: <21a9ce57421b8b8ed1989300da1bfce6cdecd994.1796965745.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH] memblock: keep KHO preserved memory out of free range walks
To: Mike Rapoport <rppt@kernel.org>,
    Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    "David Hildenbrand (Arm)" <david@kernel.org>,
    Suseendran Bhaskaran <suseendranb@google.com>,
    Pratyush Yadav <pratyush@kernel.org>,
    Pasha Tatashin <tatashin@kernel.org>,
    Mukesh Pilaniya <mpilaniy@redhat.com>,
    kexec@lists.infradead.org,
    kernel-team@meta.com
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_211850_187149_38166A40 
X-CRM114-Status: GOOD (  18.32  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

After a KHO kexec, the memory that the previous kernel preserved isn't
reserved in memblock until kho_memory_init(). Until then memblock only
allocates MEMBLOCK_KHO_NOPRSRV memory. for_each_free_mem_range() and co
are not constrained to that however, so code walking free memory also
gets this listed.

This happens for example in cma_declare_contiguous_multi(), which
Suseendran found [0]. When the hugetlb_cma area doesn't fit in one
range, the fallback can build it on top of preserved memory, and the
pages are then handed out as HugeTLB or movable pages. For example with
a 2G reservation and test_kho's test ranges:

    hugetlb_cma: reserve 2048 MiB, up to 2048 MiB per node
    cma: Reserved 2048 MiB in 2 ranges
    hugetlb_cma: reserved 2048 MiB on node 0
    [...]
    WARNING: kernel/liveupdate/kexec_handover.c:529 at kho_restore_page+0x137/0x150, CPU#0: swapper/0/1
    test_kho: KHO restore failed

early_memtest() is another such case, and with memtest= it writes its
patterns over the preserved memory before any of it has been restored.

Let's try to fix this more systemically than previous patches by having
both iterators only walk what memblock considers allocatable.

Note that calc_nr_kernel_pages() is an exception since it needs the
whole list of ranges, otherwise the hash tables will come out too small.

With this applied the reservation above correctly fails (because the
fallback no longer finds 2G free), and test_kho restores its data.

Link: https://lore.kernel.org/r/20261202001946.1226273-2-suseendranb@google.com [0]
Fixes: d59f43b57480 ("memblock: add support for scratch memory")
Signed-off-by: Chris Down <chris@chrisdown.name>
---
This is the memblock change that I asked about in [0]. If we go this
way then "mm/memtest: don't overwrite KHO preserved memory" [1] isn't
needed any more, since memtest= on a KHO boot then tests the KHO bootmem
instead of being skipped.

[0]: https://lore.kernel.org/r/axmdfizO_6qL_Hgy@chrisdown.name
[1]: https://lore.kernel.org/r/c703bd46244910a2af6dda58277c4bb101204103.1796785170.git.chris@chrisdown.name

 include/linux/memblock.h | 16 ++++++++++++++--
 mm/memblock.c            |  9 +++++++++
 mm/mm_init.c             |  4 +++-
 3 files changed, 26 insertions(+), 3 deletions(-)

diff --git a/include/linux/memblock.h b/include/linux/memblock.h
index 40e6e0aa2f8d..d3a5c3779d0f 100644
--- a/include/linux/memblock.h
+++ b/include/linux/memblock.h
@@ -336,10 +336,14 @@ void __next_mem_pfn_range(int *idx, int nid, unsigned long *out_start_pfn,
  *
  * Walks over free (memory && !reserved) areas of memblock.  Available as
  * soon as memblock is initialized.
+ *
+ * The walk only covers memory that memblock itself can allocate.
  */
 #define for_each_free_mem_range(i, nid, flags, p_start, p_end, p_nid)	\
 	__for_each_mem_range(i, &memblock.memory, &memblock.reserved,	\
-			     nid, flags, p_start, p_end, p_nid)
+			     nid,					\
+			     (flags) | memblock_free_range_flags(),	\
+			     p_start, p_end, p_nid)
 
 /**
  * for_each_free_mem_range_reverse - rev-iterate through free memblock areas
@@ -352,11 +356,14 @@ void __next_mem_pfn_range(int *idx, int nid, unsigned long *out_start_pfn,
  *
  * Walks over free (memory && !reserved) areas of memblock in reverse
  * order.  Available as soon as memblock is initialized.
+ *
+ * The walk only covers memory that memblock itself can allocate.
  */
 #define for_each_free_mem_range_reverse(i, nid, flags, p_start, p_end,	\
 					p_nid)				\
 	__for_each_mem_range_rev(i, &memblock.memory, &memblock.reserved, \
-				 nid, flags, p_start, p_end, p_nid)
+				 nid, (flags) | memblock_free_range_flags(), \
+				 p_start, p_end, p_nid)
 
 int memblock_set_node(phys_addr_t base, phys_addr_t size,
 		      struct memblock_type *type, int nid);
@@ -613,9 +620,14 @@ static inline void memtest_report_meminfo(struct seq_file *m) { }
 #ifdef CONFIG_KEXEC_HANDOVER
 void memblock_set_kho_noprsrv_only(void);
 void memblock_clear_kho_noprsrv_only(void);
+enum memblock_flags memblock_free_range_flags(void);
 #else
 static inline void memblock_set_kho_noprsrv_only(void) { }
 static inline void memblock_clear_kho_noprsrv_only(void) { }
+static inline enum memblock_flags memblock_free_range_flags(void)
+{
+	return MEMBLOCK_NONE;
+}
 #endif
 
 #endif /* _LINUX_MEMBLOCK_H */
diff --git a/mm/memblock.c b/mm/memblock.c
index 0f466fcfc719..4b9dd0682d7d 100644
--- a/mm/memblock.c
+++ b/mm/memblock.c
@@ -2573,6 +2573,15 @@ __init void memblock_clear_kho_noprsrv_only(void)
 {
 	kho_noprsrv_only = false;
 }
+
+/*
+ * The memory that the previous kernel preserved is not in memblock.reserved
+ * until kho_memory_init(), so we need to skip it until then
+ */
+enum memblock_flags __init_memblock memblock_free_range_flags(void)
+{
+	return kho_noprsrv_only ? MEMBLOCK_KHO_NOPRSRV : MEMBLOCK_NONE;
+}
 #endif
 
 #ifdef CONFIG_KEXEC_HANDOVER
diff --git a/mm/mm_init.c b/mm/mm_init.c
index 0744c433cfd2..0609ec6b46a8 100644
--- a/mm/mm_init.c
+++ b/mm/mm_init.c
@@ -1342,7 +1342,9 @@ static void __init calc_nr_kernel_pages(void)
 	unsigned long high_zone_low = arch_zone_lowest_possible_pfn[ZONE_HIGHMEM];
 #endif
 
-	for_each_free_mem_range(u, NUMA_NO_NODE, MEMBLOCK_NONE, &start_addr, &end_addr, NULL) {
+	__for_each_mem_range(u, &memblock.memory, &memblock.reserved,
+			     NUMA_NO_NODE, MEMBLOCK_NONE, &start_addr,
+			     &end_addr, NULL) {
 		start_pfn = PFN_UP(start_addr);
 		end_pfn   = PFN_DOWN(end_addr);
 

base-commit: ac7c811188aff9c65e9ae64d876a5a7146e26fa2
-- 
2.56.1


