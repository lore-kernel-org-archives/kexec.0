Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBB8D606A6A9
	for <kexec@archiver.kernel.org>; Sat, 28 Nov 2026 18:27:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XYdO6Pb6;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Hg1mtMmr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:Cc
	:To:Subject:From:References:In-Reply-To:Message-ID:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1BuqhSIPxOjAmCucDj7na1oR1XC2SnDbOY7PDeOt/i0=; b=XYdO6Pb6GY1UyUXxJlUBKDaRH6
	PRCKbTvGmknh32kVFnCHZRFzdTHnb/CZQ8s8xM5rIByrZsWzdmcI6i3oZXLB2h4BFrI0Lxo+2Z3CH
	jyePbKMivygySv9bRkzeCKFFcPSkEy+xSQ7y0hUKRAJ4rabtObaLdDjto16E5ZNoqe7t+lbUh75HZ
	hr6O6I7SoVH3HhahmmcIZ6Yz2mX+HkhZbjh6UjLQnIbjomN1FpyvV5yQDgSbLnsYs2on1XRfpLpGk
	aOPD3IghANhpPBztotVSGbteXSX5AwmOdMJtroNew6dIjMEUC1e7pIgtVFhvDXJphpAZSoaCsNqN5
	2h0epnEA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXN9J-0000000163T-2EiO;
	Sat, 28 Nov 2026 18:27:49 +0000
Received: from mail-yw1-x1136.google.com ([2607:f8b0:4864:20::1136])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXN9D-000000015xS-4Bwn
	for kexec@lists.infradead.org;
	Sat, 28 Nov 2026 18:27:45 +0000
Received: by mail-yw1-x1136.google.com with SMTP id 00721157ae682-8b4cc793704so71967507b3.2
        for <kexec@lists.infradead.org>; Sat, 28 Nov 2026 10:27:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795890463; x=1796495263; darn=lists.infradead.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1BuqhSIPxOjAmCucDj7na1oR1XC2SnDbOY7PDeOt/i0=;
        b=Hg1mtMmr4CPdo1FEO42Mpv40yZ0nC60HfbvpFC2lVtwHzNJlNs8vn5P3WDCUoT/oUI
         pNTpdrnIv4CAi5kGdsqIkmtztujD9c6Xt8/8S8GI3Pu2Irlkazhc/v4ZU7/pk6vYwDYr
         dBwku0CWCRmFYnVvfCth6+G6vn6YGFfu+diSk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795890463; x=1796495263;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1BuqhSIPxOjAmCucDj7na1oR1XC2SnDbOY7PDeOt/i0=;
        b=VZ8fSz8jf8klPccbGL4peVd7PfTe9ZM7naCAnpMzRTXZUqCvPDKkDj9iN4K924GsKe
         SShkvZS5GmO+37cwRDNJx6WZ0dly09BiZwJVjW08h4EPcob0utKHt3XVljXdCe7UOcva
         k+jA1YiS57p5FMle7aFSAcZkmFoQ1vQ8op0ngi6cagqoiaWBosOARhcHpSCbtMmsRRIo
         72WjNGtCGhJKECzydEDThEPD92wNBPXvRvxJKfqA8UEpv/zF9WAy5Gvns+z8lbXJ6dHN
         t5uxYWuZDo2l8hFHAnkbI86+8ATIl29wue9Xru/CB1HiPqGipn7HJmv7F6ef1vzf28Lp
         P50g==
X-Forwarded-Encrypted: i=1; AL+hErGDN+3DgGI4j9jEFCizxTNL+5zRCaJF8eMeUP1s8g5kWGpqll0jFZczSgG468g/XgT0tv1O3Q==@lists.infradead.org
X-Gm-Message-State: APuU4Z/flI32yUt/hf40ukrSuGyQt0Sp4WFgPaTVLbildt/MmSylzyoU
	dFJNk3eTmE/Tkdy1dkfOaL+Hm9PZzgMlJe+ehytJoAtUw8rcYNla6wr+etBK11VmP0E=
X-Gm-Gg: AZFdTZdrdE2+NpM2IOtbucuqedVcq4hkGbTDO8/MtD5qQbN9f57mgI0f34/6jo/hwTi
	EN4CzDvDwaBdhZFpFKyunksgKqRUX5VcqMjyvBtHVn8VUKzMKm7B6d8FSwkCSKI8deKsZ48E4oe
	kdq4V8Stkr43IF8k9DgA7rTDypA2i+83ZXXM3SXDpeMIgLbjDkv9hNC/mbatCBkSaMoAEnOs2F9
	XtZiRYl0s6idB07ADYaIjjj9FMpz+cKJnY/jaAZX3+2pbtogfFIzdp3jhvHfjxYJegDpqWm6BeT
	6Y96afxTGwEpXCRCYeRl+umiRz2bJfSwgqr1AdLVbQGQafnhrPkbz58Xf2asw7F/rMvpKU4S1Wb
	c6M2Lh2vVQD4KCfpdrPHcIs7Tq3w6Afz1aoxGhHMzCwjcbixsj74XD2zIHhZ1+QNTTEKtMe7bgX
	icttZyuMuIqhZr7sic4n87/hTxf0gpdXEoHuNwAngb6z4JCLjKWRI2JrGXv7KIWWMBP0E7EEf2W
	pfs19QiYg94khuoxbnGullRJ6VhDcXMoU20EO1p7yX5KxbDJE98l3f2/2+5Hgg/UofYJbrvUs03
	Rw4mdU1eD6z4oIlD9QY9i1u1nRnKCDPKdDii7Hop5rcHQExL8LKbOkpHgVmVGOE6PKirnrdgZbP
	nPnex7165GLhlyYrvunYqEZi20MZSxYH3Tt5xfjzedV7Z40qlUvDjBWYvxtW0huGaxCJoiADpWh
	xs7wgz4+d1i1fipsgiIYPep0a8UzqTmvbNdgWwAx6W5zNznaWwU7dp2jJ0qkvWza0FKBDBU+cTm
	/z9aSkCUtpFFs3ha9k0t7E4WJvw2SGecT4XKIfMOiUS
X-Received: by 2002:a05:690c:6a12:b0:8b0:c673:993c with SMTP id 00721157ae682-8b52042d88amr87827227b3.21.1795890462742;
        Sat, 28 Nov 2026 10:27:42 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5202c089dsm107728577b3.22.2026.11.28.10.27.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:27:41 -0800 (PST)
Date: Sat, 28 Nov 2026 10:27:40 -0800
Message-ID: <1b0354d4bd39765d151632c0d7ab38bbae96dffa.1795857773.git.chris@chrisdown.name>
In-Reply-To: <cover.1795857773.git.chris@chrisdown.name>
References: <cover.1795857773.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 5/7] kho: Report how much handover memory is preserved and
 restored
To: Pasha Tatashin <pasha.tatashin@soleen.com>,
    Mike Rapoport <rppt@kernel.org>,
    Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>,
    Baoquan He <baoquan.he@linux.dev>,
    Jonathan Corbet <corbet@lwn.net>,
    Shuah Khan <skhan@linuxfoundation.org>,
    kexec@lists.infradead.org,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-kselftest@vger.kernel.org,
    kernel-team@meta.com,
    Breno Leitao <leitao@debian.org>,
    sashiko-bot@kernel.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_102744_373508_F4AFB01C 
X-CRM114-Status: GOOD (  16.92  )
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

Most memory the previous kernel preserved stays reserved until its user
restores it through KHO, either to use it again or to free it. If
nothing does, it stays reserved for as long as the kernel runs. On a
hypervisor host that can be gigabytes, but amusingly nothing really
shows it reliably. The host simply has less memory than it should, which
is not exactly obvious.

All preserved memory is reserved in kho_preserved_memory_reserve(), and
everything restored through KHO goes through kho_restore_page(), so KHO
can count both easily. Let's add preserved_size and restored_size, in
bytes, to /sys/kernel/kho/incoming/.

For example, after a live update preserving a 64 MiB memfd:

                     preserved_size  restored_size
    before retrieval       67403776           8192
    after finish           67403776       67395584

The 8 KiB left are the incoming KHO FDT and LUO's FLB header.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/ABI/testing/sysfs-kernel-kho  | 10 ++++++++++
 Documentation/admin-guide/mm/kho.rst        |  3 +++
 kernel/liveupdate/kexec_handover.c          | 15 +++++++++++++++
 kernel/liveupdate/kexec_handover_internal.h |  2 ++
 kernel/liveupdate/kho_sysfs.c               | 16 ++++++++++++++++
 5 files changed, 46 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-kernel-kho b/Documentation/ABI/testing/sysfs-kernel-kho
index 21488e35d1f3..a8251d663ce6 100644
--- a/Documentation/ABI/testing/sysfs-kernel-kho
+++ b/Documentation/ABI/testing/sysfs-kernel-kho
@@ -9,3 +9,13 @@ Description:	read only
 		           the walk of its preserved memory map.
 		"failed"   The kernel rejected the handover.
 Users:		system monitoring
+
+What:		/sys/kernel/kho/incoming/preserved_size
+What:		/sys/kernel/kho/incoming/restored_size
+Date:		Nov 2026
+Contact:	kexec@lists.infradead.org
+Description:	read only
+		Bytes preserved by the previous kernel and bytes restored
+		through KHO, respectively. Both are 0 unless the incoming
+		state is "revived".
+Users:		system monitoring
diff --git a/Documentation/admin-guide/mm/kho.rst b/Documentation/admin-guide/mm/kho.rst
index 8810813a5d0a..a12c1398eff2 100644
--- a/Documentation/admin-guide/mm/kho.rst
+++ b/Documentation/admin-guide/mm/kho.rst
@@ -87,6 +87,9 @@ sysfs Interfaces
 ``/sys/kernel/kho/incoming/state``
     Status of the incoming KHO handover.
 
+``/sys/kernel/kho/incoming/preserved_size`` and ``restored_size``
+    Bytes preserved by the previous kernel and bytes restored through KHO.
+
 See Documentation/ABI/testing/sysfs-kernel-kho for the sysfs ABI.
 
 debugfs Interfaces
diff --git a/kernel/liveupdate/kexec_handover.c b/kernel/liveupdate/kexec_handover.c
index aff96aa401f8..5d9b724ab754 100644
--- a/kernel/liveupdate/kexec_handover.c
+++ b/kernel/liveupdate/kexec_handover.c
@@ -103,6 +103,8 @@ struct kho_in {
 	char previous_release[__NEW_UTS_LEN + 1];
 	u32 kexec_count;
 	enum kho_incoming_state state;
+	unsigned long preserved_pages;
+	atomic_long_t restored_pages;
 	struct kho_debugfs dbg;
 	struct kho_radix_tree radix_tree;
 };
@@ -545,6 +547,7 @@ static struct page *kho_restore_page(phys_addr_t phys, bool is_folio,
 		kho_init_pages(page, nr_pages);
 
 	adjust_managed_page_count(page, nr_pages);
+	atomic_long_add(nr_pages, &kho_in.restored_pages);
 	return page;
 }
 
@@ -636,6 +639,7 @@ static int __init kho_preserved_memory_reserve(unsigned long key, void *data)
 	info.magic = KHO_PAGE_MAGIC;
 	info.order = order;
 	page->private = info.page_private;
+	kho_in.preserved_pages += 1UL << order;
 
 	return 0;
 }
@@ -1746,6 +1750,7 @@ err:
 	kho_in.fdt_phys = 0;
 	kho_in.radix_tree.root = NULL;
 	kho_in.state = KHO_INCOMING_FAILED;
+	kho_in.preserved_pages = 0;
 }
 
 static __init int kho_out_fdt_setup(void)
@@ -1777,6 +1782,16 @@ enum kho_incoming_state kho_in_state(void)
 	return kho_in.state;
 }
 
+u64 kho_in_preserved_size(void)
+{
+	return (u64)kho_in.preserved_pages << PAGE_SHIFT;
+}
+
+u64 kho_in_restored_size(void)
+{
+	return (u64)atomic_long_read(&kho_in.restored_pages) << PAGE_SHIFT;
+}
+
 static void __init kho_in_kexec_metadata(void)
 {
 	struct kho_kexec_metadata *metadata;
diff --git a/kernel/liveupdate/kexec_handover_internal.h b/kernel/liveupdate/kexec_handover_internal.h
index b559f5d43116..9e2d1b0ef753 100644
--- a/kernel/liveupdate/kexec_handover_internal.h
+++ b/kernel/liveupdate/kexec_handover_internal.h
@@ -29,6 +29,8 @@ enum kho_incoming_state {
 };
 
 enum kho_incoming_state kho_in_state(void);
+u64 kho_in_preserved_size(void);
+u64 kho_in_restored_size(void);
 
 #ifdef CONFIG_KEXEC_HANDOVER_DEBUGFS
 int kho_debugfs_init(void);
diff --git a/kernel/liveupdate/kho_sysfs.c b/kernel/liveupdate/kho_sysfs.c
index eb2e4ce72f20..e87a417d9254 100644
--- a/kernel/liveupdate/kho_sysfs.c
+++ b/kernel/liveupdate/kho_sysfs.c
@@ -21,8 +21,24 @@ static ssize_t state_show(struct kobject *kobj, struct kobj_attribute *attr,
 }
 static struct kobj_attribute state_attr = __ATTR_RO(state);
 
+static ssize_t preserved_size_show(struct kobject *kobj,
+				   struct kobj_attribute *attr, char *buf)
+{
+	return sysfs_emit(buf, "%llu\n", kho_in_preserved_size());
+}
+static struct kobj_attribute preserved_size_attr = __ATTR_RO(preserved_size);
+
+static ssize_t restored_size_show(struct kobject *kobj,
+				  struct kobj_attribute *attr, char *buf)
+{
+	return sysfs_emit(buf, "%llu\n", kho_in_restored_size());
+}
+static struct kobj_attribute restored_size_attr = __ATTR_RO(restored_size);
+
 static struct attribute *incoming_attrs[] = {
 	&state_attr.attr,
+	&preserved_size_attr.attr,
+	&restored_size_attr.attr,
 	NULL
 };
 
-- 
2.56.1


