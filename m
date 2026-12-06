Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B79DB606A321
	for <kexec@archiver.kernel.org>; Sun,  6 Dec 2026 14:03:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MGmC5+4H;
	dkim=pass (2048-bit key) header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=bEaUrTQT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jF652c60BbBpLXYr/tIx3eRfQStlU8oWz+XdFIE/Jjc=; b=MGmC5+4HBO3I5h
	TT9pdLeQena3HduYLbV0avnoebOEgx9xSQzhPtVB+xkWtsOLVQbL5vEp7Kr2tC6y8WTh1PM5wDg1u
	Zlhz8shxNayiopljQcC1GQdcJpjU+ljnYflBtFN3wDCOT5+caz3hD9Fp2+3SFq6amAr1aNeJaZBkU
	OYfOeLpVhxmOwQszwECnoILmQOS+IYZPpgBpEXwPHt0UYxV5I1pYMfftT1EqZ08r2aOLxwztqll8I
	c3W188yZn8OAzcELPugysTp3b5SCcOdPpDGNt7ImGoAdA7gMp2henBhRvUgYpTyNsOj096/p+z6OW
	KsHyZ4DnyKnrYLR//soA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaCqH-00000003dt2-1nWM;
	Sun, 06 Dec 2026 14:03:53 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaCqE-00000003dru-1AUW
	for kexec@lists.infradead.org;
	Sun, 06 Dec 2026 14:03:52 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-4a357b1c649so1393835f8f.3
        for <kexec@lists.infradead.org>; Sun, 06 Dec 2026 06:03:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lists.scylladb.com; s=google; t=1796565828; x=1797170628; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jF652c60BbBpLXYr/tIx3eRfQStlU8oWz+XdFIE/Jjc=;
        b=bEaUrTQTIM1hxDKVOYxPLv5zxr42/YujtEx0EIZSWf/OM2/T/3qmleUW9M3KMztvth
         3FnoVOMo5uXARa0bhrqXJmQXHYdOU66EnRezr36SF7D2FfI+fQJaSZ7fwLjRb4GIibOn
         QtBKsu6RPjyZZdaX/e2HY5qLl8RbZoGNHqBIGUmwU50W0dwuwpxxT9SxnE4Ly/40K4CZ
         jCWjs61dnsJaDGfb6ZdxCYRjefFnBB2BT6pyheO2fBE44yvgsbpBvnOR1S1ZxWsVI4Pi
         PiT9mDtlAXANU/V1WyB2FFZBpqTNuUDZwWpcuUIkuyvCWikTTk2M3yrzFkxsWv7TeWFc
         J0bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796565828; x=1797170628;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jF652c60BbBpLXYr/tIx3eRfQStlU8oWz+XdFIE/Jjc=;
        b=vMZ7YDtXKF4PVzpzDLQLU1MagE0JbuC0u6tMGDnQe7UyX8NvaqoK7J7CJPem5yd+ZY
         GOraWdahKVeLwH6qcgpnKip3qSDHJyHnFlRExf7rvInz/asKrMT1nK5liXBxm9Vm+x1e
         bUWT2ywUIsUYlerrbKCaTydZ4ApSDFdsFEKb44yrznAZyLC0MEos3YsXS3M2AFLgtGLD
         3nAaVpwi21KBFWof0GddUnoei6f3nMiixRr7RvrTfaiWNbPz+CfZGt5Bg7baSifn8chs
         XxWjyfaQRjNtONZJADUVhb3UZq+N/yPbaqV1XFp5jquzd3q2A7LQdsW3ircSRKS09yYQ
         aPBw==
X-Forwarded-Encrypted: i=1; AL+hErHIFWh0GkNgKlFluuZEOGO2fn01Ha3K8C56zreXHJ949gwCSGWt1N2wWdk/J2iSVQY1G/uzvw==@lists.infradead.org
X-Gm-Message-State: APuU4Z+3q7TzYcNs5163Q8H8eh4Wos8kCuuZ8iZn7yL5ErEEKZDyO3tz
	KH5WSnExAqbBXuA7Vjjk93bhZGZbjRBnNbSsyuecaMvVliqZzSxSmOCr/SvD8XVSSCc=
X-Gm-Gg: AZFdTZdjN7mXNRYjv30QhT9N2rETL9CKphlqgsic88DejfZ/Abc8PpJK+fMu1dsu8TI
	13enaFp+TtMe0t1IndoTGxnQAXZvOg2UbKbquVTdOnpwFip9ZdWo4m1BlEiGIkjh+asij46Oi6f
	Dh7qijPd3UvbMJAodUtwi0w3hCxqURWRHoJIYtxECMISCzoxUso37oKx7YX+/tTNBIy4OKo9Aua
	iyLeJTsFwksLSX58evxl0Marknajh4wiGWAHhdkuq+KvRbrPcnP8mWJqvGYInwAzWe0jDdfYJ6j
	1AsD9OUIcV4c3C6xal9w+Q0RkpSlJnjeDYBc9NNsHvQGDngpCTXsDDkeGXUsRRO5qwi83NY3TAc
	agZNeX3uzLAzh5dKvro5qlI9E6+ILll+1RnDGoxJ3acmouOu4nnGVcNM8lLFr+DQSVBng+WjkL/
	3TP41eo8q0VJuUN3yFznnMHHBxQD2uyF0TC/6QPzhCGkmUc4fTlDyRC7w+uyZXMz6U+kwtwtRt0
	Cl9hzl7XrQmwxFB2g//3Lxnvfq2ckQzfZlSTsX65eLFtu1bfZ2B/mjjKu0eJg5J0ZxYGmN6cjSo
	Psuvbr8GPUmyRt6uP7WbaoAt1VGNYQX1VF3jVbQIkqXLQI/Yp7hHpC1A
X-Received: by 2002:a05:600c:354b:b0:4bb:b6a5:3747 with SMTP id 5b1f17b1804b1-4bbeb8d48dcmr150398495e9.18.1796565828279;
        Sun, 06 Dec 2026 06:03:48 -0800 (PST)
Received: from avi.scylladb.com ([2a09:bac6:3a92:194b::285:a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792dasm319992815e9.5.2026.12.06.06.03.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 06:03:47 -0800 (PST)
From: Avi Kivity <avi@lists.scylladb.com>
To: linux-mm@kvack.org,
	kexec@lists.infradead.org,
	Alexander Graf <graf@amazon.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Mike Rapoport <rppt@kernel.org>
Cc: Avi Kivity <avi@scylladb.com>
Subject: [PATCH v1 2/2] kho: allow disabling KHO at runtime
Date: Sun,  6 Dec 2026 16:00:41 +0200
Message-ID: <20261206140340.169986-3-avi@lists.scylladb.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206140340.169986-1-avi@lists.scylladb.com>
References: <20261206140340.169986-1-avi@lists.scylladb.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_060350_390245_C70708EC 
X-CRM114-Status: GOOD (  24.29  )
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Avi Kivity <avi@scylladb.com>

When KHO is enabled, its bootmem areas are released to the page allocator
as MIGRATE_CMA, so only movable allocations can use them. This shrinks the
memory available to unmovable kernel allocations, which hurts workloads
that
mlock() most of memory, even when kexec handover is never used.

Add /sys/kernel/kho/enabled. Reading it reports whether KHO is enabled;
writing 0 disables KHO and converts the bootmem areas to MIGRATE_MOVABLE
with release_cma_pageblocks(). KHO cannot be enabled again afterwards,
since unmovable allocations may now land in the former bootmem areas.

Disabling is refused with -EBUSY while a kexec image is loaded, since its
segments may live in bootmem with checksum verification skipped, and when
live update is enabled, since it relies on KHO to carry its state. The
kexec lock is held while disabling to serialize against kexec_file_load(),
which consults kho_is_enabled() when placing segments and deciding whether
to verify checksums.

After disabling, kho_bootmem_cnt is cleared so the former bootmem areas
are no longer special-cased by kho_bootmem_overlap(), e.g. for hotplugged
memory or new preservations. kho_enable is no longer __ro_after_init and
is accessed with READ_ONCE()/WRITE_ONCE().

Assisted-by: Claude:claude-opus-5-5
---
 Documentation/ABI/testing/sysfs-kernel-kho    |  12 ++
 .../admin-guide/kernel-parameters.txt         |   2 +
 MAINTAINERS                                   |   1 +
 kernel/liveupdate/kexec_handover.c            | 125 +++++++++++++++++-
 4 files changed, 136 insertions(+), 4 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-kernel-kho

diff --git a/Documentation/ABI/testing/sysfs-kernel-kho b/Documentation/ABI/testing/sysfs-kernel-kho
new file mode 100644
index 0000000000000..3342b6e2ee126
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-kernel-kho
@@ -0,0 +1,12 @@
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
+		live update is enabled. Once disabled, KHO cannot be enabled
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
index 42c6609a1766a..0c215e29376d5 100644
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
@@ -2112,5 +2115,119 @@ int kho_locate_mem_hole(struct kexec_buf *kbuf,
 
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
+ * enabled.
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
+	for (i = 0; i < cnt; i++) {
+		unsigned long start = PHYS_PFN(kho_bootmem[i].addr);
+		unsigned long end = start + PHYS_PFN(kho_bootmem[i].size);
+
+		release_cma_pageblocks(start, end);
+	}
+
+	pr_info("disabled, released %u bootmem areas\n", cnt);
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
-- 
2.56.1


