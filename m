Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45373606A68C
	for <kexec@archiver.kernel.org>; Tue, 29 Dec 2026 01:30:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Y4KtDgLI;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LpNKyBGy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WIFPy4pCDaVsz+qfDAney7ALOZoXay6Wo0vrDinl1VI=; b=Y4KtDgLIaaxLF/
	hN53d2Py6ZphnPCXvQVfneut1P7srkf6HNoK84oL4h8kyojuZvyloDn2vZeIOTX+OI6Jc30UZdNV0
	76cYxJh5e25YK2d5+OQwygKZBDj3Q87rXG+MiqbKKZpE2+yUFPAHx3Z/dhRP/EYLMuDvsswa73Por
	namjImBQmx6lObsA3umY82FFUTkAB3DWdESBIsYrdb7rO/X2wmBme7Jf0SSSwGHLWM0+Ht023b93z
	nOHSt47CVgTOM/yWT4J21aoJAXMLBH056PppqS2waY9JXmkfSUYAGp3XtssL1U/SxawTah6EonmQc
	xGSww1FtdDIwScaeFMjg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiM33-00000003Fux-42Q1;
	Tue, 29 Dec 2026 01:30:45 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiM32-00000003FuD-4441
	for kexec@lists.infradead.org;
	Tue, 29 Dec 2026 01:30:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B3CD443606;
	Tue, 29 Dec 2026 01:30:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FE291F00AEA;
	Tue, 29 Dec 2026 01:30:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798507844;
	bh=WIFPy4pCDaVsz+qfDAney7ALOZoXay6Wo0vrDinl1VI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LpNKyBGyLUZ94GyQLcwd7Xs2+Q/FVDGyXDnPfxvvpHbBz1ReubM78TIIwpXBC8ZLF
	 yDDUnR2g72kC0xmnbgNMDB+zERuihH04YwJhczNYOOZLB72LI9blnP/8LJO9QLeIBl
	 +sYEuxxzS/2aCrqBsyubv3Z4EsDn1rwEokhGIjnhz8O31L7a/BOIqbnW+G9OrV6Vjj
	 573JT3uKaw8vRcD1wsixsYqRnAgDn1GkxttClfczKb5DsgFtXFR3TsX2oz7AV/hr8f
	 PKPAkSnoKbwQ2ZUh3YK4LGWiUjeKb/OHPZQYVbXkS3jSMU8kZmW2wJJ5/gPhxIiDI2
	 kY/DFUpMRuyfQ==
From: Pasha Tatashin <tatashin@kernel.org>
To: akpm@linux-foundation.org,
	artem.bityutskiy@linux.intel.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	david@kernel.org,
	dmatlack@google.com,
	graf@amazon.com,
	juri.lelli@redhat.com,
	kexec@lists.infradead.org,
	liveupdate@lists.linux.dev,
	luto@kernel.org,
	mingo@redhat.com,
	pbonzini@redhat.com,
	peterz@infradead.org,
	pratyush@kernel.org,
	rafael@kernel.org,
	seanjc@google.com,
	ssengar@linux.microsoft.com,
	tglx@kernel.org,
	tim.c.chen@linux.intel.com,
	tony.luck@intel.com,
	vincent.guittot@linaro.org,
	vinicius.gomes@intel.com,
	x86@kernel.org
Cc: bsegall@google.com,
	dietmar.eggemann@arm.com,
	eddie.dong@intel.com,
	hpa@zytor.com,
	kprateek.nayak@amd.com,
	kvm@vger.kernel.org,
	lenb@kernel.org,
	liam@infradead.org,
	linux-acpi@vger.kernel.org,
	linux-edac@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-pm@vger.kernel.org,
	mgorman@suse.de,
	mhocko@suse.com,
	mtosatti@redhat.com,
	riel@surriel.com,
	rostedt@goodmis.org,
	rppt@kernel.org,
	sheng@linux.intel.com,
	vbabka@kernel.org,
	vschneid@redhat.com
Subject: [PATCH v3 06/19] x86/smp: Flush deferred WBINVD before system suspend
Date: Mon, 28 Dec 2026 20:30:06 -0500
Message-ID: <20261229013019.4014719-7-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261229013019.4014719-1-tatashin@kernel.org>
References: <20261229013019.4014719-1-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Before the system enters suspend, offline CPUs parked in MWAIT must not
retain dirty private cache lines that could be lost across a sleep
transition or missed once firmware takes over. Although the offline
hotplug hook skips deferral when cpuhp_tasks_frozen is set, that only
covers CPUs taken offline during suspend itself; CPUs that were already
offline beforehand (such as via sysfs or nosmt) stay parked with WBINVD
deferred.

Register a syscore suspend callback when deferred WBINVD is initialized
so any remaining deferred offline CPUs flush their caches before suspend
proceeds. Using syscore_suspend() also covers hibernation and
CONFIG_KEXEC_JUMP, running on the sole online CPU with interrupts
disabled and propagating a timeout to abort suspend.

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 arch/x86/kernel/smpboot.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/arch/x86/kernel/smpboot.c b/arch/x86/kernel/smpboot.c
index aff74511d019..c78eee9cc8b6 100644
--- a/arch/x86/kernel/smpboot.c
+++ b/arch/x86/kernel/smpboot.c
@@ -67,6 +67,7 @@
 #include <linux/mc146818rtc.h>
 #include <linux/acpi.h>
 #include <linux/rwsem.h>
+#include <linux/syscore_ops.h>
 
 #include <asm/acpi.h>
 #include <asm/cacheinfo.h>
@@ -1685,6 +1686,20 @@ void arch_cpuhp_online_unlock(unsigned int cpu)
 	up_write(&mwait_dead_rwsem);
 }
 
+static int mwait_dead_syscore_suspend(void *data)
+{
+	/* Sole online CPU with IRQs off; no lock needed, polls via udelay(). */
+	return __smp_wbinvd_mwait_play_dead(NULL);
+}
+
+static const struct syscore_ops mwait_dead_syscore_ops = {
+	.suspend = mwait_dead_syscore_suspend,
+};
+
+static struct syscore mwait_dead_syscore = {
+	.ops = &mwait_dead_syscore_ops,
+};
+
 /* Called only once intel_idle registers (Intel-only, always mwait_play_dead). */
 void __init smp_mwait_wbinvd_init(void)
 {
@@ -1698,6 +1713,8 @@ void __init smp_mwait_wbinvd_init(void)
 	    !cpu_feature_enabled(X86_FEATURE_SELFSNOOP))
 		return;
 
+	if (IS_ENABLED(CONFIG_PM_SLEEP))
+		register_syscore(&mwait_dead_syscore);
 	static_branch_enable(&mwait_wbinvd_supported);
 }
 
-- 
2.98.0.rc2.307.g244b56dba8-goog


