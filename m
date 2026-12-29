Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECBD3606A68E
	for <kexec@archiver.kernel.org>; Tue, 29 Dec 2026 01:31:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lRFqP/ZT;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F2xyqDiH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=i8M6o02COTH233czR5mipcJljMeWryqkM6OgPafqNCc=; b=lRFqP/ZTQ7NxC5
	2lMd6fKbs25+Xzp+NWDWv68dwoDzI8XIxGCRDPKQu7LsR4pGmadQO2fmbdvWJTYTYKd5wkk0SUnEM
	0qo+da+U0HNFnAEqPt1kA/dEHGA+7mwnQfgpc0nlUfEcFLKgi3wsobpUjfbxNn1IrPKc1YK0v31YL
	21UnVpNN/hRtEfdLIjwVizx47NZTBm1ZpDX5lk+nNXqFeEmdnwUiq9aiUAVkqXwHN9fQ6nRzJEMUU
	MJDD4INuVObxkC4hv0NxeptPHxZov3tt45ZwVE45mzQs9fFwrSpT2blMDPverJS+5BKDaw6FkDg38
	WNHfm01H8Jfg7TFl7v1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiM3k-00000003GYJ-2dtJ;
	Tue, 29 Dec 2026 01:31:28 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiM3j-00000003GXQ-2R8o
	for kexec@lists.infradead.org;
	Tue, 29 Dec 2026 01:31:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 56AE640B55;
	Tue, 29 Dec 2026 01:31:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3257E1F008B5;
	Tue, 29 Dec 2026 01:31:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798507887;
	bh=i8M6o02COTH233czR5mipcJljMeWryqkM6OgPafqNCc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F2xyqDiHVbQAUp2FMugeUfjdQeHQeG27GLrhzQMZeE3UojWgWhHCeVeUYXdEvS1Ed
	 FlustK9f5fMXUCnA5KrW+7G7KHePrB9hTQiaNz0wRSoHJQgkMWR00Cf/AeF39UYDB9
	 8+ugmzxYfwCuJ6tOLJcyoWk5gFgizlmKVmOhAbgaMeuUQr/9go8LX7le7MhPgZrFhY
	 F2dX6DANTjwZAMQgaPQdtOyowOrbv/szJvV6dXiT6MXrgD1zPxatJVcoV8HVVJruXk
	 xdBFMgw+hZ0d9kxL00b6YUVgLzXRxgbuoaNVJeTxwMYX0rP41iUdIOx+HBizNUVHC1
	 M+Is1gLhnBcBg==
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
Subject: [PATCH v3 19/19] mm/vmstat: Avoid redundant per-CPU stat_threshold writes in refresh_zone_stat_thresholds()
Date: Mon, 28 Dec 2026 20:30:19 -0500
Message-ID: <20261229013019.4014719-20-tatashin@kernel.org>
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

Every CPU online and offline step refreshes vmstat thresholds by first
zeroing every online CPU's per-node threshold across all nodes and then
unconditionally rewriting every zone and node threshold inside the zone
loop.

In practice, the threshold only changes when the online CPU count
crosses a power of two, and on large normal zones (>= 16 GB) it stays
clamped at 125 once 64 or more CPUs are online. Rewriting it every time
needlessly dirties remote per-CPU cachelines with the same value and
briefly exposes a zero threshold on live CPUs.

Compute each node's threshold across its populated zones first, update
per-node thresholds once outside the zone loop, and write a CPU's
threshold only when it actually changes (using READ_ONCE/WRITE_ONCE
against concurrent kswapd updates).

2-socket, 480-CPU Intel Xeon 6985P-C (N=479, mean of 10 runs):
  Offline:   3.36 s ->  2.96 s (-12.0%)
  Online:    1.97 s ->  1.84 s (-6.7%)
  Total:     5.33 s ->  4.80 s (-10.0%)
  refresh_zone_stat_thresholds() (cpu479 offline / online):
    1,312.7 us -> 80.2 us (-93.9%) / 1,456.2 us -> 87.5 us (-94.0%)

2-socket, 512-CPU AMD EPYC 9B45 (N=511, mean of 10 runs):
  Offline:   2.57 s ->  2.48 s (-3.7%)
  Online:    1.24 s ->  1.23 s (-0.5%)
  Total:     3.81 s ->  3.71 s (-2.6%)
  refresh_zone_stat_thresholds() (cpu511 offline / online):
    56.9 us -> 26.1 us (-54.1%) / 38.9 us -> 28.6 us (-26.5%)

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 mm/vmstat.c | 62 ++++++++++++++++++++++++++++-------------------------
 1 file changed, 33 insertions(+), 29 deletions(-)

diff --git a/mm/vmstat.c b/mm/vmstat.c
index c6beac6be2bc..668c6f6a6937 100644
--- a/mm/vmstat.c
+++ b/mm/vmstat.c
@@ -280,41 +280,45 @@ void refresh_zone_stat_thresholds(void)
 	int cpu;
 	int threshold;
 
-	/* Zero current pgdat thresholds */
 	for_each_online_pgdat(pgdat) {
-		for_each_online_cpu(cpu) {
-			per_cpu_ptr(pgdat->per_cpu_nodestats, cpu)->stat_threshold = 0;
-		}
-	}
+		int pgdat_threshold = 0;
 
-	for_each_populated_zone(zone) {
-		struct pglist_data *pgdat = zone->zone_pgdat;
-		unsigned long max_drift, tolerate_drift;
+		for (int z = 0; z < MAX_NR_ZONES; z++) {
+			unsigned long max_drift, tolerate_drift;
 
-		threshold = calculate_normal_threshold(zone);
+			zone = &pgdat->node_zones[z];
+			if (!populated_zone(zone))
+				continue;
 
-		for_each_online_cpu(cpu) {
-			int pgdat_threshold;
+			threshold = calculate_normal_threshold(zone);
+			/* Base nodestat threshold on the largest populated zone. */
+			pgdat_threshold = max(threshold, pgdat_threshold);
 
-			per_cpu_ptr(zone->per_cpu_zonestats, cpu)->stat_threshold
-							= threshold;
+			for_each_online_cpu(cpu) {
+				s8 *pz = &per_cpu_ptr(zone->per_cpu_zonestats, cpu)->stat_threshold;
 
-			/* Base nodestat threshold on the largest populated zone. */
-			pgdat_threshold = per_cpu_ptr(pgdat->per_cpu_nodestats, cpu)->stat_threshold;
-			per_cpu_ptr(pgdat->per_cpu_nodestats, cpu)->stat_threshold
-				= max(threshold, pgdat_threshold);
+				if (READ_ONCE(*pz) != threshold)
+					WRITE_ONCE(*pz, threshold);
+			}
+
+			/*
+			 * Only set percpu_drift_mark if there is a danger that
+			 * NR_FREE_PAGES reports the low watermark is ok when in fact
+			 * the min watermark could be breached by an allocation
+			 */
+			tolerate_drift = low_wmark_pages(zone) - min_wmark_pages(zone);
+			max_drift = num_online_cpus() * threshold;
+			if (max_drift > tolerate_drift)
+				zone->percpu_drift_mark = high_wmark_pages(zone) +
+						max_drift;
 		}
 
-		/*
-		 * Only set percpu_drift_mark if there is a danger that
-		 * NR_FREE_PAGES reports the low watermark is ok when in fact
-		 * the min watermark could be breached by an allocation
-		 */
-		tolerate_drift = low_wmark_pages(zone) - min_wmark_pages(zone);
-		max_drift = num_online_cpus() * threshold;
-		if (max_drift > tolerate_drift)
-			zone->percpu_drift_mark = high_wmark_pages(zone) +
-					max_drift;
+		for_each_online_cpu(cpu) {
+			s8 *pn = &per_cpu_ptr(pgdat->per_cpu_nodestats, cpu)->stat_threshold;
+
+			if (READ_ONCE(*pn) != pgdat_threshold)
+				WRITE_ONCE(*pn, pgdat_threshold);
+		}
 	}
 }
 
@@ -333,8 +337,8 @@ void set_pgdat_percpu_threshold(pg_data_t *pgdat,
 
 		threshold = (*calculate_pressure)(zone);
 		for_each_online_cpu(cpu)
-			per_cpu_ptr(zone->per_cpu_zonestats, cpu)->stat_threshold
-							= threshold;
+			WRITE_ONCE(per_cpu_ptr(zone->per_cpu_zonestats, cpu)->stat_threshold,
+				   threshold);
 	}
 }
 
-- 
2.98.0.rc2.307.g244b56dba8-goog


