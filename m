Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C3AE606A31F
	for <kexec@archiver.kernel.org>; Sun,  6 Dec 2026 21:35:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KHj+SHUL;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=t3tDAtyk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:Cc
	:To:Subject:From:References:In-Reply-To:Message-ID:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jp+Zo0H9ZBTiW7rBi4EgU02rrLoXHxq1KK954WqNkFw=; b=KHj+SHULycjIoiGCueHnAry/sI
	ccNlhPTBV8iwvO2nocuFLDJNzsAcIMrFmo2TI7YJqO3WYL7jAtgV/W5gLLjw7Ng616gngMkMuspXy
	DUsKwfWzBHG0wQsEU5OiYlv/+h6oIcIBY69k0tEVdJ/syljaCcaYvpCUcuXd4TMuLM3GRohqLhHwh
	UkUoDXRuc6MJHoI+JkNHD/1PoBkKakv7IWskItj8JN1Af9eOxyWSxt+DCGjzAxfxYvaMCPzRpP1bc
	sHUVcSscy6drc4ItaI2UrL/NoGrbnTiDYh+1w+wGeAz7UPnQ+Jsm36X3gnYahJX+mG5O7Oyjft7v9
	0y9hgr2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaJtF-000000046wq-0qxx;
	Sun, 06 Dec 2026 21:35:25 +0000
Received: from mail-yx1-xb12c.google.com ([2607:f8b0:4864:20::b12c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaJt2-000000046cw-2uwB
	for kexec@lists.infradead.org;
	Sun, 06 Dec 2026 21:35:23 +0000
Received: by mail-yx1-xb12c.google.com with SMTP id 956f58d0204a3-67dabd38cdfso2408992d50.2
        for <kexec@lists.infradead.org>; Sun, 06 Dec 2026 13:35:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796592911; x=1797197711; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jp+Zo0H9ZBTiW7rBi4EgU02rrLoXHxq1KK954WqNkFw=;
        b=t3tDAtyk9nNfplIe64q4EdGy2df0J+YcMCA3xRHLXvNXyGp+1tsHs54HQINJGJPzRZ
         5/M7WagfD8yxMwZBjAI0PLN07qGTb4YGUNb7fpfc+nAarSbUOeoiUzv4W2oq58SREJST
         JLoYvGKKGEmb6uqDzXimHlZSYlBQg2wGakqXs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796592911; x=1797197711;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jp+Zo0H9ZBTiW7rBi4EgU02rrLoXHxq1KK954WqNkFw=;
        b=XJWnV0Lx38MPLYsFP3iLYczZ5MFNikdAYWaHSGrGtGUO/c20N2J/vdgetY6SjKeMts
         y4y57v+u716Ja4NS5w9EiNW+z7+jew8j7FQuVS0NKHP1HF2gFOpMu9rBstVZIbvFZEIa
         tO0zzfMoLZP5+OUpYK1wg08E55oIc98qwMjV8KocqeICISzeW45kCtsSG8Y4xWafvYdL
         y1aWjUJ0bDD6hQxin3Ae5sWHoh9qpF51AFm1Ndouu/BC1r/0rcpQSqYjanD07CJZya20
         9TjFqnKQA2SdKpRMAnqVrKmrIKF/pXOAZJA00c13la44m+K2Egi7DGyigmnqFQX3rSuh
         /pjg==
X-Forwarded-Encrypted: i=1; AL+hErFqTuLkhBsUTe7e6exPFKDdphgX509aLLTF9h2IAY+WzLawG4lVv2hGkQ9XQme8s2byeLwBtw==@lists.infradead.org
X-Gm-Message-State: AB4q+uFYCu9tySVKuZMVx2Peu/ACg7iZAD/Fyd9vlb6vVo0zUAvhCY5c
	MDCxmFcQKcjOppkqXDmuFoFoAZpMQUUIR/YGUBHJkAEesJp64HReMrhoe/w/iSUgUHg=
X-Gm-Gg: AZFdTZc3FUhzqq3UtNlfqR++6ZJ+IYAxR6AMIqobT/m51pHzi2oqCr1wsccXeA8po3S
	QV2nkxohAMXsVj94duXch4C4jT9Gtuq+esBjEw427HZMnCwr2FV24BogXHzNYZX7OChpT1Q9HZn
	7MJ2K8mht2m/cEnsv01n/Z2EVXooHprNUYsUkuVoaXGCP1DAnCTi9d6Cx1VEiJGHILWb4L06urF
	Ce3bIrvgyQDENiAMzOxUbWglVKBaMDaVBTmjuCjDod8X2ZAEwzOO8lFLONvOnRR29w+0Xrpc843
	n7p33Twwcv4pQ/OFZjYixZXamm/CrolzSBHCajVDDJ2/HZOoHXM/p3+9EHv0+qCbOyyeQzVQBRu
	LRZIxrte7ung6nU3bZP2cCPYZY42Pe1BEIwnEmPRFhRg+iATNlusK6SSFgloRzOJMz8EnDvEyoy
	V17AcWwV0WHl1MPLExzcfX7efXbG2SKgyHzOwaUHKBpjdHA/oBHWO4ZnESz3zD75zzvwNyxT2hW
	0tMZ+nN4HzrN18PVDuYKn25fB33oJiMOpcSerpn40iyX0NoTgow281ufTMVedWHgpJrgVvd33ag
	z3amrxEjupIrITUS7+6Fu4EEusVN8239WCedXNsrlvRyJp/c8t6vvvgxKika2Mx6Pr7p+JomvGe
	mVlZxOqAwSwCQcqAZ8sHIurf4qwAoJtlhJSDnlW8OLjLirqn4NJhH7+HBMUC00ToUWVA0ponvOy
	Qz9oEOCSAnKjcjbNNQOxu1/VTKp7RNS9OtAMaw9vBth4FVcYuQOCvuWR1ldoKKxqPS1NJBaePAv
	kVUMbKYihGnP7qO22rOrTc=
X-Received: by 2002:a05:690e:13cd:b0:67c:1fc:2a49 with SMTP id 956f58d0204a3-67f6ec7e617mr3760918d50.54.1796592911335;
        Sun, 06 Dec 2026 13:35:11 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0c087d4bsm3656289d50.4.2026.12.06.13.35.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:35:10 -0800 (PST)
Date: Sun, 06 Dec 2026 13:35:09 -0800
Message-ID: <34cde057de08e05f40a6b0e52e859d33e35f4595.1796592593.git.chris@chrisdown.name>
In-Reply-To: <cover.1796592593.git.chris@chrisdown.name>
References: <cover.1796592593.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [RFC PATCH 2/3] memblock: add memblock_phys_alloc_hugetlb()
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
X-CRM114-CacheID: sfid-20261206_133512_755005_03A103E1 
X-CRM114-Status: GOOD (  20.79  )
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
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

memblock_alloc_hugetlb() allocates boot memory for HugeTLB pages.
Importantly it is excluded when sizing bootmem.

hugetlb_cma areas need the same treatment, but CMA can't use
memblock_alloc_hugetlb() for it. CMA needs an alignment that isn't the
size, a minimum and a maximum address (for example 4G and the limit),
and a physical address rather than a virtual one. So let's move the
allocation into memblock_phys_alloc_hugetlb(), which takes those and
returns a physical address, and make memblock_alloc_hugetlb() a wrapper
around it.

When a candidate overlaps bootmem, the retry now steps to the next
aligned candidate, which is @align away, instead of past the whole
candidate. With @align smaller than @size, stepping by @size would skip
candidates that start inside the range just rejected, and some of those
may not overlap bootmem. memblock_alloc_hugetlb() passes @align equal to
@size, so its retry is the same as before. The number of retries now
grows with the overlap divided by @align. Each retry is a memblock
search at boot, so the extra cost is boot time.

There is no intended change in behaviour for memblock_alloc_hugetlb().
We are going to use memblock_phys_alloc_hugetlb() in the next commit.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 include/linux/memblock.h |  4 +++
 mm/memblock.c            | 73 +++++++++++++++++++++++++++++-----------
 2 files changed, 58 insertions(+), 19 deletions(-)

diff --git a/include/linux/memblock.h b/include/linux/memblock.h
index 40e6e0aa2f8d..32257bbdf2d8 100644
--- a/include/linux/memblock.h
+++ b/include/linux/memblock.h
@@ -418,6 +418,10 @@ void *memblock_alloc_try_nid_raw(phys_addr_t size, phys_addr_t align,
 void *memblock_alloc_try_nid(phys_addr_t size, phys_addr_t align,
 			     phys_addr_t min_addr, phys_addr_t max_addr,
 			     int nid);
+phys_addr_t memblock_phys_alloc_hugetlb(phys_addr_t size, phys_addr_t align,
+					phys_addr_t min_addr,
+					phys_addr_t max_addr, int nid,
+					bool exact_nid);
 void *memblock_alloc_hugetlb(phys_addr_t size, int nid, bool exact_nid);
 
 static __always_inline void *memblock_alloc(phys_addr_t size, phys_addr_t align)
diff --git a/mm/memblock.c b/mm/memblock.c
index d81f2074e16e..06636d2a0483 100644
--- a/mm/memblock.c
+++ b/mm/memblock.c
@@ -1745,32 +1745,41 @@ void * __init memblock_alloc_try_nid_raw(
 }
 
 /**
- * memblock_alloc_hugetlb - allocate boot memory for HugeTLB pages
+ * memblock_phys_alloc_hugetlb - allocate boot memory for HugeTLB
  * @size:      size of the memory to be allocated in bytes
+ * @align:     alignment of the memory
+ * @min_addr:  the lower bound of the memory region to allocate (phys address)
+ * @max_addr:  the upper bound of the memory region to allocate (phys address),
+ *             or %MEMBLOCK_ALLOC_ACCESSIBLE to allocate only from memory
+ *             limited by memblock.current_limit value
  * @nid:       nid of the free memory to find, %NUMA_NO_NODE for any node
  * @exact_nid: only allocate from the specified nid. If %false, the specified
  *             nid is tried first, and then all nodes are tried as fallback.
  *
- * HugeTLB pages are always aligned by their size, so the alignment matches
- * @size. Since the memory is for userspace, mirrored memory is not used. The
- * memory is not zeroed. Does not panic if request cannot be satisfied.
+ * Since the memory is for userspace, mirrored memory is not used. HugeTLB pages
+ * can be preserved with KHO, so KHO bootmem is not used either. The memory is
+ * not zeroed. Does not panic if request cannot be satisfied.
  *
  * Return:
- * Virtual address of allocated memory block on success, %NULL on failure.
+ * Physical address of allocated memory block on success, %0 on failure.
  */
-void * __init memblock_alloc_hugetlb(phys_addr_t size, int nid, bool exact_nid)
+phys_addr_t __init memblock_phys_alloc_hugetlb(phys_addr_t size,
+					       phys_addr_t align,
+					       phys_addr_t min_addr,
+					       phys_addr_t max_addr, int nid,
+					       bool exact_nid)
 {
 	enum memblock_flags flags = choose_memblock_flags();
-	phys_addr_t addr, start = 0, end = MEMBLOCK_ALLOC_ACCESSIBLE;
+	phys_addr_t addr, start = min_addr, end = max_addr;
 
-	memblock_dbg("%s: %llu bytes, nid=%d, exact_nid=%d %pS\n", __func__,
-		     (u64)size, nid, exact_nid, (void *)_RET_IP_);
+	memblock_dbg("%s: %llu bytes align=0x%llx nid=%d exact_nid=%d from=%pa max_addr=%pa %pS\n",
+		     __func__, (u64)size, (u64)align, nid, exact_nid, &min_addr,
+		     &max_addr, (void *)_RET_IP_);
 
 	/* Don't waste mirrored memory on HugeTLB pages. */
 	flags &= ~MEMBLOCK_MIRROR;
 retry:
-	/* HugeTLB pages are always aligned by their size. */
-	addr = memblock_find_in_range_node(size, size, start, end, nid, flags);
+	addr = memblock_find_in_range_node(size, align, start, end, nid, flags);
 	if (addr)
 		goto found;
 
@@ -1782,37 +1791,63 @@ retry:
 		 * update start or end. Now that the search is opening to all
 		 * nodes, reset them.
 		 */
-		start = 0;
-		end = MEMBLOCK_ALLOC_ACCESSIBLE;
+		start = min_addr;
+		end = max_addr;
 
 		goto retry;
 	}
 
 	/* Found nothing... :-( */
-	return NULL;
+	return 0;
 
 found:
 	/*
 	 * HugeTLB pages can be preserved with KHO and no preserved memory can
-	 * be in bootmem. So retry if found address overlaps with bootmem.
+	 * be in bootmem. So retry if found address overlaps with bootmem. The
+	 * next candidate is @align away from this one.
 	 *
 	 * Bootmem areas are normally not very large, so this shouldn't take too
 	 * many retries.
 	 */
 	if (kho_bootmem_overlap(addr, size)) {
 		if (memblock_bottom_up())
-			start = addr + size;
+			start = addr + align;
 		else
-			end = addr;
+			end = addr + size - align;
 
 		goto retry;
 	}
 
 	if (__memblock_reserve(addr, size, nid, MEMBLOCK_RSRV_KERN | MEMBLOCK_RSRV_HUGETLB))
-		return NULL;
+		return 0;
 
 	memblock_prep_allocation(addr, size, true);
-	return phys_to_virt(addr);
+	return addr;
+}
+
+/**
+ * memblock_alloc_hugetlb - allocate boot memory for HugeTLB pages
+ * @size:      size of the memory to be allocated in bytes
+ * @nid:       nid of the free memory to find, %NUMA_NO_NODE for any node
+ * @exact_nid: only allocate from the specified nid. If %false, the specified
+ *             nid is tried first, and then all nodes are tried as fallback.
+ *
+ * HugeTLB pages are always aligned by their size, so the alignment matches
+ * @size. Since the memory is for userspace, mirrored memory is not used. The
+ * memory is not zeroed. Does not panic if request cannot be satisfied.
+ *
+ * Return:
+ * Virtual address of allocated memory block on success, %NULL on failure.
+ */
+void * __init memblock_alloc_hugetlb(phys_addr_t size, int nid, bool exact_nid)
+{
+	phys_addr_t addr;
+
+	addr = memblock_phys_alloc_hugetlb(size, size, 0,
+					   MEMBLOCK_ALLOC_ACCESSIBLE, nid,
+					   exact_nid);
+
+	return addr ? phys_to_virt(addr) : NULL;
 }
 
 /**
-- 
2.56.1


