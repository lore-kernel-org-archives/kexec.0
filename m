Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E138606A32D
	for <kexec@archiver.kernel.org>; Tue,  8 Dec 2026 21:12:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dBGk8fVL;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=sVJgd1Hp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:Cc
	:To:Subject:From:References:In-Reply-To:Message-ID:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FbG5Nj0t4gETPREFja67b5GZBx5hfjFZwb5XmutvOqQ=; b=dBGk8fVLOCgn4jO/TcWCE5v3N8
	j7ObZ1le53FViqN0hduW9vEtEU1TjLopPGQS0EPWQRvmgWD63TFdJCXPHCBI7RCtgXxkcBCB6Pl0G
	P97w/Bmjn2wVkIvrPDTW53nmRNRRNFd2axDHsEXcCA8iLDGMiTY0Deb1O2thz2C401WVnkVisPOyU
	gOcqLIjWOTgv6xnZlJtawEYublpsihg5i2y5nNlp84XDEnLsBdFXTHo0+z7l1ubNsc4k+dopjUnTK
	Uft0YD3VgSUAcBZKKwF6S/+j6SVDdM8o3tCnIYQcX70ZqBSHhxxK0hPnlIaU7Y15dyPrPQszQi3/2
	MJP1IjZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2Tj-0000000AN6s-3UQG;
	Tue, 08 Dec 2026 21:12:03 +0000
Received: from mail-yw1-x1134.google.com ([2607:f8b0:4864:20::1134])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2Sc-0000000AMkz-2JFg
	for kexec@lists.infradead.org;
	Tue, 08 Dec 2026 21:11:39 +0000
Received: by mail-yw1-x1134.google.com with SMTP id 00721157ae682-8b5c0d8a835so3352797b3.2
        for <kexec@lists.infradead.org>; Tue, 08 Dec 2026 13:10:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796764253; x=1797369053; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FbG5Nj0t4gETPREFja67b5GZBx5hfjFZwb5XmutvOqQ=;
        b=sVJgd1HpYcIN35RUMim9rie+8A9Lkz3Tt/K48/iJwYZwJUDIjtlCtYSjci9RBjR3Sa
         HmVSO8YMgqiPoZAV4gKW7XmyMluRufRDWm1nxBD8qKa3jueyjTfUk6XcysSV/EaxwmvW
         Om+QhHgUHGXGIN/nceJsQrwgxUNWn+1RwbTkw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796764253; x=1797369053;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FbG5Nj0t4gETPREFja67b5GZBx5hfjFZwb5XmutvOqQ=;
        b=Epr/h5tYkW1TS1YgdIqMndkDcdE0Po4QAP/+wjv3WG+ucLGdGdW9IyXJkk3kmIN4U7
         Px1jEHaqpzHoPCDUf5gvfAg6RZl+Lk8YU+mZkch8CmeBAPKQHfvgXpvUjsIA/AHvrG1H
         B78nZzd7mRf0tM7Ebi5V/NdiMcqx9g91THOcmyox0j9rH0jEZuI9vbIpy0f2znv8zXdY
         YqAx8p/OkF7PpJ89zKbNLWtiRibcvt1JrbG7/mFysgVVRFALqtVqd1MUvhkkHIfHFZCP
         xmvnXAKr1WQBKwZk78SkqnyOle4G7KIue+dWOife07Zvo8NWZM4C+qMAUeS/ggHJsMCd
         Hsyg==
X-Forwarded-Encrypted: i=1; AL+hErFcwuc4DVEX2rC9ZXE6pYJMMKd2ebXNO3QHbT+81VhFfC0hLLK9JY6gP2jX0ceesuovuuUndQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uHWWQJ+YaPgEnQ+ZUxlbMdoMLTdhVT+g9xLQ6UdTh8a5Tfr+MGg
	eVnuUfGFOufhH7J6lsLYgygVgBY/28WAmMYThLUzg3IosECZWaR7x3ORO9xj5uoFoIY=
X-Gm-Gg: AZFdTZfZmHsVsuF3ODixcYuo4obDePPBWqJSF+fk8UbDmGmbkQvgt1eIWaXEeM1/vVh
	k+5oMV/eKxVoAectb756S2zDx2FJfZ904p4mfaocVtkykh5kSAmOlO+TEX4BqbSP+U0vVWEUi69
	B/nU15osBUcXqjNvyH2df1M5DP2xntldhPFv9vcLXav24WJ8QUh42Z978yzzMbST4Z82ZRrEmU+
	2guURhb5rX/AtaZJq6q8UGfSJAjD9J1AxtzWw3ryg9qf7gk/qTLJpf9hdGmpcsWqM/7Nc+GQKRs
	EDN2KfjyRO+/3r93moTNel7RAiRaHRktSuOgwLggzETGh0t3erTSkJ7b36iB10KhZ++wOmdBqIt
	+g6nWCF5mHTQ4/0Es89YPs5dJn0GdCOPtic3bRZJmxn1lxOx+NiSqS1vuWyZnrBlJPUun3Bxpom
	nq8trpvJQhyfuiiKAgI6rp3pO5oIcTvu80HieiNvRuvZbkaJRzkHiIRI93p6UyaYY8RCeDVvSEm
	xjg7cQALiO4UWIzkq7ui9F6/xNnepsqNJFh83dQMlmd0nlidTkIC8H/62cFjOrsedoJbqfVh+KJ
	/X2IVSckB3AdGn8YqdT3vBhuqO5JMkqBDDf3CO0yWIV7xe9+3eYHh0sVYuMyBNyIhZ+iDbERM7h
	nGcRs/+WwBY+DrbB//LEJ4PHNcTQqMDrjXDBQarrut4ZzzavfAkiREQWF/oUr94sH12rdW5HSkD
	PQKRxq8RS3uOoc3r7F7onbVJU/Fl4o+J2BcSez8n6zH6NNQKo0NDQUGlJCz8BP10F1cTHIoqFke
	9tDXHoOWMpMHMR/wDGE4GhH+JHDxvdmb/w/8pPz6A==
X-Received: by 2002:a05:690c:12:b0:8b4:d621:8849 with SMTP id 00721157ae682-8b7359e56cbmr3263937b3.15.1796764253309;
        Tue, 08 Dec 2026 13:10:53 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7364ea303sm1426767b3.4.2026.12.08.13.10.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:10:52 -0800 (PST)
Date: Tue, 08 Dec 2026 16:10:50 -0500
Message-ID: <3e9cb7667b68535a6cdf6c7dad733537a7fa6277.1796764025.git.chris@chrisdown.name>
In-Reply-To: <cover.1796764025.git.chris@chrisdown.name>
References: <cover.1796764025.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [RFC PATCH v2 2/3] memblock: add memblock_phys_alloc_hugetlb()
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
X-CRM114-CacheID: sfid-20261208_131058_468003_AABF6928 
X-CRM114-Status: GOOD (  22.92  )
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
@size, so its retry is the same as before.

Getting past a bootmem area now takes up to (@size + the area's size) /
@align retries. For hugetlb_cma, @align is the gigantic page size, which
is at least 1 GiB on the architectures that support KHO, so that is
about one retry for each GiB of the area and of the bootmem it overlaps.
Each retry is a memblock search at boot, so the extra cost is boot time.

There is no intended change in behaviour for memblock_alloc_hugetlb().
We are going to use memblock_phys_alloc_hugetlb() in the next commit.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 include/linux/memblock.h |  4 +++
 mm/memblock.c            | 70 +++++++++++++++++++++++++++++-----------
 2 files changed, 56 insertions(+), 18 deletions(-)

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
index d81f2074e16e..9a04627d1db5 100644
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
 
@@ -1782,14 +1791,14 @@ retry:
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
@@ -1801,18 +1810,43 @@ found:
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


