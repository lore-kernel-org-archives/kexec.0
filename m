Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68A44606A688
	for <kexec@archiver.kernel.org>; Mon,  7 Dec 2026 15:36:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mqgQvhdr;
	dkim=pass (2048-bit key) header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=KKrjlDB3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HXKWbcGW8cxu7jobE+T0ASMHgmVkWazgM30QPox+OQk=; b=mqgQvhdrGI3Qa4
	4XkU637KScBRWXElzP91NhiBkmohFUgGZZ9PLCOLb/xaCufPdS404/dFmIbUpu+G2S4DJ8SxHERxK
	OAOB0fjaarkZTwQ4KSY4uDMIhF6z3K2L35u6kW9QUVYFGetSV1qD7dHRCqQDacNrnjOW+ICnBHgI1
	pFjm2QUR8A2Cszdu23vJonz4XX/dEx36Y8IXpqNFHH4e5+k85CQqqZwC7ci1K6queRNLRZLCsFkkK
	bf7+6XIAxTI6S3HBTqFCAlBOL3UR6/I0WqCLP3F2WGHEpqQs5lGWq9QWulN8hmkhI1FjYJKnczlAM
	1gRdLD6waSQzcEs4bstA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaalK-00000006EII-0GIu;
	Mon, 07 Dec 2026 15:36:22 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaalH-00000006EF0-020n
	for kexec@lists.infradead.org;
	Mon, 07 Dec 2026 15:36:20 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bb606491faso20906115e9.3
        for <kexec@lists.infradead.org>; Mon, 07 Dec 2026 07:36:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lists.scylladb.com; s=google; t=1796657777; x=1797262577; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HXKWbcGW8cxu7jobE+T0ASMHgmVkWazgM30QPox+OQk=;
        b=KKrjlDB3IMfu6Yaoh1+/porvAEFGwnxV3r8Bhi5KE2I/iW/wO29TqHQnQoheFfzURD
         bmBn1Od3Kp/5M/Kw9uETUiPfWUVCHAVWbIvpeOoaNmPWeEUAUKb25lBTzp0VX6jrhFKu
         hczWbiN5SGQU/Ip234eD9cxlnvYszauyQsIbrvBvcGJ/37r1Jba82FoyS5OdAX6Db/hP
         AE7V9RXQziFKtgURZ3aymJlVC78+pSnbIZ9b/CoyTYU1iF6w4x/5HuAisTK9ITSjXZcX
         rBMlhYQbpxCJgSi86pFYljcmfK3LdzrhHdyfnUUvP4KBROsIpu/ibM3rJcBcSIYWkl+f
         2ozg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657777; x=1797262577;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HXKWbcGW8cxu7jobE+T0ASMHgmVkWazgM30QPox+OQk=;
        b=resoZzScP1F8n1+674poYXVsc20X16E8utJnmXIE2OuQMNrFVhQS1Q3Tm/202gdCC5
         orEUucVub0dbxRU2fNlxTpuutHGWiXcYm73PSAvkJagUpVdPxmI6djzztNBl2Hitkpho
         BsHIKiGNjBPLbsR6PZK2obzWp9dm+nfr/Ggn/erIGIgCe+yXbnknvp/nsrIu3Jfh1qDi
         oTEQIidQyRuRh6kjYjaYzs1nkUdfFtuPQEIRaW01B0RsTMnvwXW9T1sTQ5dYWKz/+3i7
         ORlx1cKQtWwqm7Aog4xyL1WYzk/KhnW/VbRMmOfYxOnayGU28bW9L7GAHx8OKpeeoJci
         /NeQ==
X-Forwarded-Encrypted: i=1; AL+hErGQUmpi7LX0O7PEisWtbZWXtBCjH6FVC4trNXKGfO77XgcDBAna6cYPpIDhzJdpT4muZFK06A==@lists.infradead.org
X-Gm-Message-State: APuU4Z8b+iRMWtkPITKhP5MCJLtaZpH8z67RYXDBQ3KQ0nwKnjtuDaqu
	YiIXmO/CB+LdHQzcXvd7Bsr26JOyprqqxvxzW/wJ7R0awqCx9aKPo2n0b5IAPejIIfEXd0XRWMY
	ojque
X-Gm-Gg: AZFdTZcQ65vJUWPWqdQ1UsLWDbPSWjfDj+9Ho5jNoarLjAmClvd+GY/xNUX1+IugAnu
	RUwlT9+Y0UNwwVxGoYav72lpsZQE0hgfEKZ3BzPxMNIVDYmsrXwOoCeEGEPwyMhm2NycqnJpFPq
	ZdA3sZPLGd76Yva0fvd/qRXmGvbSahicobvRNl2AOMFpr82v9zHZt0jpOZbGb3OtQGfsbDCfEx6
	7estXf//SPF7pPUz8XVkJO4eIKzed/Jix+9/pRAnXo5d+pLNeVqMcqDnME19cHCTtby3kBrMON6
	erebAMV55BgEK55jOAB7/Yfh+rbF7VmlVjE4v696er3ddLb9BlKg0/4IDKfYNuV1doNXWuXKCYa
	pL0rh7kC+2Q94OqynhiaKhuhhTaO1bbQMW5fR0ac2srb4YFKi4IIkdu8ZvR69LLmo4yeNf9HeQC
	5Z66ETNfxp/Ja67uTxwLk/dbyEOsdyzn01viwgV95RhDXA8Xs6Rry9K0F5UIMhChO4zCoqJU0bm
	AKVfVwmttBahaK/uciSUef3p/Sq1pWAh3Rzm3Mhfc+jClLRDPVgBvgiQmujUhK8E0kzUFwypCwB
	h5AP93SJpgt79ozpdL9J0ObIkvUAuggHpm23eqCKY3IqtUv0UoLtAwKL/CGwvOqh6HRW1KHHfsd
	KTPBDLHzv
X-Received: by 2002:a05:600c:354f:b0:4bb:be79:2d with SMTP id 5b1f17b1804b1-4bbeb8cafc3mr235244135e9.12.1796657777112;
        Mon, 07 Dec 2026 07:36:17 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac6:3a92:194b::285:8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17ee1fbsm127814355e9.4.2026.12.07.07.36.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:36:16 -0800 (PST)
From: Avi Kivity <avi@lists.scylladb.com>
Date: Mon, 07 Dec 2026 17:35:52 +0200
Subject: [PATCH v2 2/2] kho: allow disabling KHO at runtime
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-kho-runtime-disable-v2-2-6cd810c34767@scylladb.com>
References: <20261207-kho-runtime-disable-v2-0-6cd810c34767@scylladb.com>
In-Reply-To: <20261207-kho-runtime-disable-v2-0-6cd810c34767@scylladb.com>
To: linux-mm@kvack.org, kexec@lists.infradead.org, 
 Alexander Graf <graf@amazon.com>, Pratyush Yadav <pratyush@kernel.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: David Hildenbrand <david@kernel.org>, 
 Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Avi Kivity <avi@scylladb.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796657768; l=10732;
 i=avi@scylladb.com; s=20261207; h=from:subject:message-id;
 bh=LIj1UmW1BrmpS2toanAUlaApxoC9gffVxJ7jOpb2lDA=;
 b=bZO91i13bkO165s3uuV3OoVWXc7mDGoPYou0LZVut8CBUUM+zZ2qpivoPfPRkAbjhU2J20++e
 5ZJeJFaQ+CwDTcrkVp8i0HuR6zQynJyKLs3M0O/dOp9Tvqw8vMiM/O9
X-Developer-Key: i=avi@scylladb.com; a=ed25519;
 pk=2K+yhJKeAwIimoqtYsyAFF0oL6AXRvX+aWeqM6IjA8g=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_073619_132839_184EC6A0 
X-CRM114-Status: GOOD (  30.56  )
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-24.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Avi Kivity <avi@scylladb.com>

When KHO is enabled, its bootmem areas are released to the page allocator
as MIGRATE_CMA, so only movable allocations can use them. This shrinks the
memory available to unmovable kernel allocations, which hurts workloads
that mlock() most of memory, even when kexec handover is never used.

Add /sys/kernel/kho/enabled. Reading it reports whether KHO is enabled;
writing 0 disables KHO and converts the bootmem areas to MIGRATE_MOVABLE
with release_cma_pageblocks(). KHO cannot be enabled again afterwards,
since unmovable allocations may now land in the former bootmem areas.

Disabling is refused with -EBUSY while a kexec image is loaded, since its
segments may live in bootmem with checksum verification skipped, and when
live update is enabled, since it relies on KHO to carry its state. The
kexec lock is held while switching KHO off to serialize against
kexec_file_load(), which consults kho_is_enabled() when placing segments
and deciding whether to verify checksums. It is dropped before releasing
the bootmem areas, so crash kexec and crash hotplug updates are not
blocked by the scan.

Disabling is refused with -EOPNOTSUPP after a KHO boot: the bootmem
pageblocks are then made MIGRATE_CMA without being accounted in
zone->cma_pages, and early CMA areas managed by mm/cma.c may have been
placed inside bootmem, so they cannot be released blindly.

After disabling, kho_bootmem_cnt is cleared so the former bootmem areas
are no longer special-cased by kho_bootmem_overlap(), e.g. for hotplugged
memory or new preservations. Readers of kho_bootmem_cnt snapshot it with
READ_ONCE(). kho_enable is no longer __ro_after_init and is accessed with
READ_ONCE()/WRITE_ONCE().

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Avi Kivity <avi@scylladb.com>
---
 Documentation/ABI/testing/sysfs-kernel-kho      |  13 +++
 Documentation/admin-guide/kernel-parameters.txt |   2 +
 MAINTAINERS                                     |   1 +
 kernel/liveupdate/kexec_handover.c              | 144 +++++++++++++++++++++++-
 kernel/liveupdate/kexec_handover_debugfs.c      |   8 +-
 5 files changed, 162 insertions(+), 6 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-kernel-kho b/Documentation/ABI/testing/sysfs-kernel-kho
new file mode 100644
index 0000000000000..994333c284d76
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-kernel-kho
@@ -0,0 +1,13 @@
+What:		/sys/kernel/kho/enabled
+Date:		November 2026
+KernelVersion:	7.5
+Contact:	linux-mm@kvack.org
+Description:
+		Reads 1 if Kexec HandOver (KHO) is enabled, 0 otherwise.
+
+		Writing 0 disables KHO and returns its bootmem areas, which
+		are otherwise restricted to movable allocations, to general
+		use. This fails with -EBUSY while a kexec image is loaded or
+		live update is enabled, and with -EOPNOTSUPP if the kernel
+		was booted via KHO. Once disabled, KHO cannot be enabled
+		again until the next boot; writing 1 then fails with -EINVAL.
diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index dce9b8f3ae980..587e926d5ca27 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -3021,10 +3021,12 @@ Kernel parameters
 	kho=		[KEXEC,EARLY]
 			Format: { "0" | "1" | "off" | "on" | "y" | "n" }
 			Enables or disables Kexec HandOver.
 			"0" | "off" | "n" - kexec handover is disabled
 			"1" | "on" | "y" - kexec handover is enabled
+			KHO can later be disabled at runtime, releasing its
+			bootmem reservation, via /sys/kernel/kho/enabled.
 
 	kho_bootmem=	[KEXEC,EARLY]
 			Format: ll[KMG],mm[KMG],nn[KMG] | nn%
 
 			Defines the size of the KHO boot memory region. The
diff --git a/MAINTAINERS b/MAINTAINERS
index 84cb98ef4c498..713a4b7693fe3 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -14788,10 +14788,11 @@ M:	Pratyush Yadav <pratyush@kernel.org>
 R:	Alexander Graf <graf@amazon.com>
 L:	kexec@lists.infradead.org
 L:	linux-mm@kvack.org
 S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
+F:	Documentation/ABI/testing/sysfs-kernel-kho
 F:	Documentation/admin-guide/mm/kho.rst
 F:	Documentation/core-api/kho/*
 F:	include/asm-generic/kexec_handover.h
 F:	include/linux/kexec_handover.h
 F:	include/linux/kho/
diff --git a/kernel/liveupdate/kexec_handover.c b/kernel/liveupdate/kexec_handover.c
index 42c6609a1766a..c972c764aa8b3 100644
--- a/kernel/liveupdate/kexec_handover.c
+++ b/kernel/liveupdate/kexec_handover.c
@@ -17,10 +17,13 @@
 #include <linux/count_zeros.h>
 #include <linux/kasan.h>
 #include <linux/kexec.h>
 #include <linux/kexec_handover.h>
 #include <linux/kho_radix_tree.h>
+#include <linux/kobject.h>
+#include <linux/liveupdate.h>
+#include <linux/sysfs.h>
 #include <linux/utsname.h>
 #include <linux/kho/abi/kexec_handover.h>
 #include <linux/kho/abi/kexec_metadata.h>
 #include <linux/libfdt.h>
 #include <linux/list.h>
@@ -65,15 +68,15 @@ union kho_page_info {
 	};
 };
 
 static_assert(sizeof(union kho_page_info) == sizeof(((struct page *)0)->private));
 
-static bool kho_enable __ro_after_init = IS_ENABLED(CONFIG_KEXEC_HANDOVER_ENABLE_DEFAULT);
+static bool kho_enable __read_mostly = IS_ENABLED(CONFIG_KEXEC_HANDOVER_ENABLE_DEFAULT);
 
 bool kho_is_enabled(void)
 {
-	return kho_enable;
+	return READ_ONCE(kho_enable);
 }
 EXPORT_SYMBOL_GPL(kho_is_enabled);
 
 static int __init kho_parse_enable(char *p)
 {
@@ -804,14 +807,14 @@ static phys_addr_t __init bootmem_size_node(int nid)
 	return round_up(size, BOOTMEM_ALIGNMENT_BYTES);
 }
 
 bool kho_bootmem_overlap(phys_addr_t phys, size_t size)
 {
+	unsigned int i, cnt = READ_ONCE(kho_bootmem_cnt);
 	phys_addr_t bootmem_start, bootmem_end;
-	unsigned int i;
 
-	for (i = 0; i < kho_bootmem_cnt; i++) {
+	for (i = 0; i < cnt; i++) {
 		bootmem_start = kho_bootmem[i].addr;
 		bootmem_end = kho_bootmem[i].addr + kho_bootmem[i].size;
 
 		if (phys < bootmem_end && (phys + size) > bootmem_start)
 			return true;
@@ -2112,5 +2115,138 @@ int kho_locate_mem_hole(struct kexec_buf *kbuf,
 
 	ret = kho_walk_bootmem(kbuf, func);
 
 	return ret == 1 ? 0 : -EADDRNOTAVAIL;
 }
+
+/**
+ * kho_disable - Disable KHO at runtime and release the bootmem areas
+ *
+ * The bootmem areas are kept as MIGRATE_CMA so that they can only hold
+ * movable allocations, which leaves less memory for unmovable kernel
+ * allocations. This hurts workloads that mlock() most of memory. Users that
+ * do not need kexec handover can give that memory back to general use here.
+ *
+ * KHO cannot be re-enabled afterwards, since unmovable allocations may land
+ * in the former bootmem areas.
+ *
+ * Return: 0 on success, -EBUSY if a kexec image is loaded or live update is
+ * enabled, -EOPNOTSUPP if the kernel was booted via KHO.
+ */
+static int kho_disable(void)
+{
+	unsigned int i, cnt;
+	int err = 0;
+
+	/*
+	 * Holding the kexec lock serializes against kexec_file_load(), which
+	 * places segments into bootmem and skips checksum verification based
+	 * on kho_is_enabled().
+	 */
+	if (!kexec_trylock())
+		return -EBUSY;
+
+	if (!kho_enable)
+		goto out_unlock;
+
+	/*
+	 * After a KHO boot, the bootmem pageblocks were made MIGRATE_CMA
+	 * without being accounted in zone->cma_pages, and early boot CMA
+	 * areas managed by mm/cma.c may have been placed inside bootmem.
+	 */
+	if (is_kho_boot()) {
+		err = -EOPNOTSUPP;
+		goto out_unlock;
+	}
+
+	/*
+	 * A loaded image may have segments in bootmem and no checksums, and
+	 * live update relies on KHO to carry its state over.
+	 */
+	if (kexec_image || liveupdate_enabled()) {
+		err = -EBUSY;
+		goto out_unlock;
+	}
+
+	WRITE_ONCE(kho_enable, false);
+
+	/*
+	 * Stop treating the former bootmem areas specially: preservations
+	 * there are now allowed and hotplugged memory is not made CMA.
+	 */
+	cnt = kho_bootmem_cnt;
+	WRITE_ONCE(kho_bootmem_cnt, 0);
+
+	/*
+	 * kexec_file_load() now sees KHO disabled, so drop the kexec lock
+	 * rather than hold it across memory hotplug locking and the long
+	 * bootmem scan below, where it would make crash kexec and crash
+	 * hotplug updates fail their trylock.
+	 */
+	kexec_unlock();
+
+	for (i = 0; i < cnt; i++) {
+		unsigned long start = PHYS_PFN(kho_bootmem[i].addr);
+		unsigned long end = start + PHYS_PFN(kho_bootmem[i].size);
+
+		release_cma_pageblocks(start, end);
+	}
+
+	pr_info("disabled, released %u bootmem areas\n", cnt);
+	return 0;
+
+out_unlock:
+	kexec_unlock();
+	return err;
+}
+
+static ssize_t enabled_show(struct kobject *kobj, struct kobj_attribute *attr,
+			    char *buf)
+{
+	return sysfs_emit(buf, "%d\n", kho_is_enabled());
+}
+
+static ssize_t enabled_store(struct kobject *kobj, struct kobj_attribute *attr,
+			     const char *buf, size_t count)
+{
+	bool enable;
+	int err;
+
+	err = kstrtobool(buf, &enable);
+	if (err)
+		return err;
+
+	if (enable)
+		return kho_is_enabled() ? count : -EINVAL;
+
+	err = kho_disable();
+
+	return err ? err : count;
+}
+
+static struct kobj_attribute kho_enabled_attr = __ATTR_RW_MODE(enabled, 0600);
+
+static struct attribute *kho_attrs[] = {
+	&kho_enabled_attr.attr,
+	NULL,
+};
+
+static const struct attribute_group kho_attr_group = {
+	.attrs = kho_attrs,
+};
+
+static int __init kho_sysfs_init(void)
+{
+	struct kobject *kobj;
+	int err;
+
+	kobj = kobject_create_and_add("kho", kernel_kobj);
+	if (!kobj)
+		return -ENOMEM;
+
+	err = sysfs_create_group(kobj, &kho_attr_group);
+	if (err)
+		kobject_put(kobj);
+
+	return err;
+}
+late_initcall(kho_sysfs_init);
diff --git a/kernel/liveupdate/kexec_handover_debugfs.c b/kernel/liveupdate/kexec_handover_debugfs.c
index 3a91c47ad7a6d..4d2c04aaae04d 100644
--- a/kernel/liveupdate/kexec_handover_debugfs.c
+++ b/kernel/liveupdate/kexec_handover_debugfs.c
@@ -76,20 +76,24 @@ void kho_debugfs_blob_remove(struct kho_debugfs *dbg, void *blob)
 	}
 }
 
 static int bootmem_phys_show(struct seq_file *m, void *v)
 {
-	for (int i = 0; i < kho_bootmem_cnt; i++)
+	unsigned int cnt = READ_ONCE(kho_bootmem_cnt);
+
+	for (int i = 0; i < cnt; i++)
 		seq_printf(m, "0x%llx\n", kho_bootmem[i].addr);
 
 	return 0;
 }
 DEFINE_SHOW_ATTRIBUTE(bootmem_phys);
 
 static int bootmem_len_show(struct seq_file *m, void *v)
 {
-	for (int i = 0; i < kho_bootmem_cnt; i++)
+	unsigned int cnt = READ_ONCE(kho_bootmem_cnt);
+
+	for (int i = 0; i < cnt; i++)
 		seq_printf(m, "0x%llx\n", kho_bootmem[i].size);
 
 	return 0;
 }
 DEFINE_SHOW_ATTRIBUTE(bootmem_len);

-- 
2.56.1


