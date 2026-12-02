Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B39B4606A687
	for <kexec@archiver.kernel.org>; Wed,  2 Dec 2026 00:20:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VsRpb2C+;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PahiWzc6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=N0BXgN8xVp2qVmNwYAvPwj3X/i11rpPoxRsw41GyaOw=; b=VsRpb2C+ZxZSWvMM525GnJ76HP
	XHbu9oC52JED/RSH4GMAFvgTb9H/9yKHpv/Moh44nPXLO5y+XFhM4Gccgu3F21O5WmGGv4N4HP9sI
	oC/+Ajj/COI4PsHRm5e1MTqcEbeh5g/GF+JkRBpG7jC/zqOr4RPDBlFFg7hhniS2nUpDfyMYZugVQ
	+p+EEbjUbQ/5HWqhc6VD2ywiC4oZtK14K1AUs3XqJ0zoGchF//NN2gtMy0rbPd6EPYbOP6xZki1k2
	jCj83YVuFcUto4OB5Mb6/YHVqu9YMA+mCs9AkD7uIeRP5bJ/vK/5gAgVSQn20v6ekT7Y2aSYERstS
	KiwebUyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYY50-00000009jEi-1b5a;
	Wed, 02 Dec 2026 00:20:14 +0000
Received: from mail-dl1-x1245.google.com ([2607:f8b0:4864:20::1245])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYY4y-00000009jA6-0Vuq
	for kexec@lists.infradead.org;
	Wed, 02 Dec 2026 00:20:13 +0000
Received: by mail-dl1-x1245.google.com with SMTP id a92af1059eb24-1b592e9841bso11886896c88.1
        for <kexec@lists.infradead.org>; Tue, 01 Dec 2026 16:20:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796170810; x=1796775610; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N0BXgN8xVp2qVmNwYAvPwj3X/i11rpPoxRsw41GyaOw=;
        b=PahiWzc6qS/Op3RNqX6P0yye0ZhQFEgMCCuRTyqWbEzVmBKHZNaw4w5M4/umOTQW4s
         wdbpkQFGmtBBo09RBLMQlUTD93fDt2eITiWk/wkYPlPtNr+aDJU32Zmt6GGie2vYhsiJ
         B130AUHKRX9P/tEurQaThHADlVmnxk6mwjhi7Ri4mkmTRMtA1NQp61F3AEbknvmbSLN4
         ycLEhbhyEuQiRy+IBjpZD3Oa/U7xqWcd8AhRdcqi90ZxDcvxBDZ7HsN4ojXhSQMvYCl2
         3M9I/Cj8sQQyN07LkLVgxGZ9a4FNmZ3lYzjwrhTGOQNIayHPg8IZ6ulCc1gmFBFbaN18
         pMYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170810; x=1796775610;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N0BXgN8xVp2qVmNwYAvPwj3X/i11rpPoxRsw41GyaOw=;
        b=iMR1kFgWFVU1LUc9n03idZsgVobJRLCRFms0f7QHk6nPxPYR5k9XYOyAyR1v6ZpZ9N
         Iws3ztpn6bzteoUtZwuUKZN001n4GIRD4c5NhlwKHtVVhgOmprKc1SnzP1anWGF+xY2T
         U4e9/JZzPgmcw8Jvq/2wQ9WQH0BkyzUas0zlxizAh4Vr4CAvQXws4EWo/ruMs5/Yz/OA
         /QIcUkfT4Hjcxo90pGV+ppB78zyo7D5rgsjLWYjhLzvR/t9KRWBGS2rhlaLSp8irHy52
         5FaY11jM/pLhHG+FnS6luSWKK5AhFWWvYHE2TavbPEppItvvtCSxWrG5JFKpSuyFifTU
         PiYw==
X-Forwarded-Encrypted: i=1; AL+hErHlUwW1nsbTgwQ3VJO+wPIPNTNACMj03K0u928L14fODkcITudU9YaE4XV46VjtkbpPVwqsog==@lists.infradead.org
X-Gm-Message-State: APuU4Z85sUjf3zpUjgZLENqlvdcv16UNlr+chgiAgXYOhk/PnxL7XK83
	pl1/2YAYWN3+Bb2tzjpd2ZaHopMtKLUZMqI6oQ8IsGRnFo1/vWK40zjpw8A95nLtPtvUpTG3sRz
	vwTZV+sWKHnugmUTg3sUbqcbPsw==
X-Received: from dlbtu5.prod.google.com ([2002:a05:7022:3c05:b0:1a7:44f:3bc7])
 (user=suseendranb job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7022:ea46:20b0:1b5:23c0:4f15 with SMTP id a92af1059eb24-1b556918196mr36130179c88.39.1796170809975;
 Tue, 01 Dec 2026 16:20:09 -0800 (PST)
Date: Wed,  2 Dec 2026 00:19:38 +0000
In-Reply-To: <20261202001946.1226273-1-suseendranb@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202001946.1226273-1-suseendranb@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202001946.1226273-4-suseendranb@google.com>
Subject: [RFC PATCH 03/11] x86/mm: add early direct-map unmap helpers for boot carveouts
From: Suseendran Bhaskaran <suseendranb@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
	Dan Williams <djbw@kernel.org>, David Hildenbrand <david@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Alison Schofield <alison.schofield@intel.com>, 
	Andy Lutomirski <luto@kernel.org>, Borislav Petkov <bp@alien8.de>, 
	Catalin Marinas <catalin.marinas@arm.com>, Changyuan Lyu <changyuanl@google.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Dave Jiang <dave.jiang@intel.com>, 
	David Rientjes <rientjes@google.com>, Frank van der Linden <fvdl@google.com>, "H. Peter Anvin" <hpa@zytor.com>, 
	Ingo Molnar <mingo@redhat.com>, Ira Weiny <iweiny@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	"Liam R. Howlett" <liam@infradead.org>, Mark Rutland <mark.rutland@arm.com>, 
	Michal Hocko <mhocko@suse.com>, Oscar Salvador <osalvador@suse.de>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Peter Zijlstra <peterz@infradead.org>, 
	Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Thomas Gleixner <tglx@kernel.org>, 
	Vishal Verma <vishal.l.verma@intel.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Will Deacon <will@kernel.org>, kexec@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-cxl@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	nvdimm@lists.linux.dev, x86@kernel.org, 
	Suseendran Bhaskaran <suseendranb@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_162012_171301_222E04E1 
X-CRM114-Status: GOOD (  18.21  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-26.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

init_mem_mapping() maps all memblock.memory ranges (populated from
E820_TYPE_RAM) into the direct map and records them in pfn_mapped[]
before NUMA discovery. Leaving memory carved out after SRAT setup in
pfn_mapped[] and the direct map causes three problems:

 - With CONFIG_KASAN=y, kasan_init() allocates writable shadow RAM (1/8
   of the carved size) from remaining System RAM and conflicts with
   kasan_add_zero_shadow() on ZONE_DEVICE or memmap_on_memory hotplug.
 - arch_add_memory() ignores non-PAGE_KERNEL attributes (such as
   pgprot_decrypted() or pgprot_noncached()) when direct-map entries are
   already present.
 - Unbound ranges stay mapped in the host direct map until a driver binds
   them.

Add arch_boot_carveout_early() to trim carved PFNs from pfn_mapped[]
before kasan_init(), arch_boot_carveout_unmap() to split straddling
1 GiB PUD leaves and unmap PMD-aligned carveouts before SMP bringup, and
an empty arch_boot_carveout_enable() stub for architecture parity.
Runtime arch_add_memory() and arch_remove_memory() remain unchanged.

Signed-off-by: Suseendran Bhaskaran <suseendranb@google.com>
---
 arch/x86/mm/init_64.c          | 85 ++++++++++++++++++++++++++++++++++
 include/linux/memory_hotplug.h |  4 ++
 2 files changed, 89 insertions(+)

diff --git a/arch/x86/mm/init_64.c b/arch/x86/mm/init_64.c
index 2a635b7f78ea..d027438c6bc8 100644
--- a/arch/x86/mm/init_64.c
+++ b/arch/x86/mm/init_64.c
@@ -31,6 +31,8 @@
 #include <linux/memory_hotplug.h>
 #include <linux/memremap.h>
 #include <linux/nmi.h>
+#include <linux/overflow.h>
+#include <linux/range.h>
 #include <linux/gfp.h>
 #include <linux/kcore.h>
 
@@ -1281,6 +1283,89 @@ void __ref arch_remove_memory(u64 start, u64 size, struct vmem_altmap *altmap)
 	__remove_pages(start_pfn, nr_pages, altmap);
 	kernel_physical_mapping_remove(start, start + size);
 }
+
+static int __init split_direct_map_pud_boundary(unsigned long vaddr)
+{
+	unsigned long base_pfn;
+	unsigned int i, level;
+	pmd_t *pmd_table;
+	pgprot_t prot;
+	pud_t *pud;
+
+	if (IS_ALIGNED(vaddr, PUD_SIZE))
+		return 0;
+
+	pud = (pud_t *)lookup_address(vaddr, &level);
+	if (!pud || level != PG_LEVEL_1G || !pud_present(*pud))
+		return 0;
+
+	base_pfn = pud_pfn(*pud);
+	prot = pud_pgprot(*pud);
+	pmd_table = pmd_alloc_one(&init_mm, vaddr & PUD_MASK);
+	if (!pmd_table)
+		return -ENOMEM;
+
+	for (i = 0; i < PTRS_PER_PMD; i++)
+		set_pmd(&pmd_table[i],
+			pfn_pmd(base_pfn + i * PTRS_PER_PTE, prot));
+
+	spin_lock(&init_mm.page_table_lock);
+	paravirt_alloc_pmd(&init_mm, __pa(pmd_table) >> PAGE_SHIFT);
+	set_pud(pud, __pud(__pa(pmd_table) | _KERNPG_TABLE));
+	spin_unlock(&init_mm.page_table_lock);
+
+	update_page_count(PG_LEVEL_1G, -1);
+	update_page_count(PG_LEVEL_2M, PTRS_PER_PMD);
+	flush_tlb_all();
+
+	return 0;
+}
+
+void __init arch_boot_carveout_enable(void)
+{
+}
+
+void __init arch_boot_carveout_early(phys_addr_t start, phys_addr_t size)
+{
+	unsigned long start_pfn = PFN_DOWN(start);
+	unsigned long end_pfn = PFN_UP(start + size);
+	unsigned long low = 1UL << (32 - PAGE_SHIFT);
+	int i;
+
+	if (start_pfn >= end_pfn)
+		return;
+
+	subtract_range(pfn_mapped, E820_MAX_ENTRIES, start_pfn, end_pfn);
+	nr_pfn_mapped = clean_sort_range(pfn_mapped, E820_MAX_ENTRIES);
+	max_pfn_mapped = nr_pfn_mapped ? pfn_mapped[nr_pfn_mapped - 1].end : 0;
+
+	if (start_pfn < low) {
+		max_low_pfn_mapped = 0;
+		for (i = 0; i < nr_pfn_mapped && pfn_mapped[i].start < low; i++)
+			max_low_pfn_mapped = min_t(u64, pfn_mapped[i].end, low);
+	}
+}
+
+int __init arch_boot_carveout_unmap(phys_addr_t start, phys_addr_t size)
+{
+	phys_addr_t end;
+	int err;
+
+	if (!size || check_add_overflow(start, size, &end) ||
+	    !IS_ALIGNED(start | size, PMD_SIZE))
+		return -EINVAL;
+	if (WARN_ON_ONCE(!after_bootmem || num_online_cpus() > 1))
+		return -EBUSY;
+
+	err = split_direct_map_pud_boundary((unsigned long)__va(start));
+	if (!err)
+		err = split_direct_map_pud_boundary((unsigned long)__va(end));
+	if (err)
+		return err;
+
+	kernel_physical_mapping_remove(start, end);
+	return 0;
+}
 #endif /* CONFIG_MEMORY_HOTPLUG */
 
 static struct kcore_list kcore_vsyscall;
diff --git a/include/linux/memory_hotplug.h b/include/linux/memory_hotplug.h
index ec71debc0673..10527722057a 100644
--- a/include/linux/memory_hotplug.h
+++ b/include/linux/memory_hotplug.h
@@ -140,6 +140,10 @@ extern void arch_remove_memory(u64 start, u64 size, struct vmem_altmap *altmap);
 extern void __remove_pages(unsigned long start_pfn, unsigned long nr_pages,
 			   struct vmem_altmap *altmap);
 
+void arch_boot_carveout_enable(void);
+void arch_boot_carveout_early(phys_addr_t start, phys_addr_t size);
+int arch_boot_carveout_unmap(phys_addr_t start, phys_addr_t size);
+
 /* reasonably generic interface to expand the physical pages */
 extern int __add_pages(int nid, unsigned long start_pfn, unsigned long nr_pages,
 		       struct mhp_params *params);

