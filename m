Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1BE0606A330
	for <kexec@archiver.kernel.org>; Tue, 29 Dec 2026 01:31:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uFxvlCYR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SGFT9Oc8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YfK3aCHqPMzAFMNFkTiF3+0Cz/mn144PgsKCvGTWgvI=; b=uFxvlCYRjJIF/E
	mckQckaQF3xv4hbeefvxfaCqm+YHF39aPPnirk4/6ryR2yiS4Oy2ptQkIWQ5sfo13M7ohCHGHc0Vk
	dPkT3g6cL8h9wPbH+c7T+gJq8ZtT6piL7mox4ZymRrSlgJcTH2ERfc3XzMEctB/b+hs74aA+sCBsY
	USsFWUsDXB2JpqbH3mRoMaqKBhEbahHEKCEmt4w1vD1Mwt7DIyLfOsfEctlWKywAk/QnFZg5J5r25
	LkyYvZoZ55vgO0sKRGr3KdSBiqAeXICirc68JTlRvUZChhA2e2aQ6aZFFwAgtVvUGgFLuOiv3lBMG
	kZ5Sv1Oqtobibsx3AHmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiM3K-00000003G97-2bAd;
	Tue, 29 Dec 2026 01:31:02 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiM3J-00000003G7Q-1SZS
	for kexec@lists.infradead.org;
	Tue, 29 Dec 2026 01:31:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1CAE6418CB;
	Tue, 29 Dec 2026 01:31:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBD641F008B4;
	Tue, 29 Dec 2026 01:30:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798507861;
	bh=YfK3aCHqPMzAFMNFkTiF3+0Cz/mn144PgsKCvGTWgvI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SGFT9Oc8cUl9dA/21giJEfe5ifrKu3I+gvxgQvyp883FCeSuA6cxuxPhpLdez849x
	 6Rox3QsULUDIRwj8elYZixD6R3JaXnJYLF+6G1814ZJ4URQak5S/MEOAYzUZU0clZ6
	 cNTCNWWk3R1AW7oDMCEdIN3lDkASTdYLRqTaAJww0p36RzJy4kdmXZqG2iInOTFCJx
	 EXN1lCEtaBXy702XKpGb8wlSkT86p8i0c5P7+YO2HLiGDsSpSSi3+T5Q9V+SeYLcSL
	 2uEPztPnbMurFiaqDJYTwxgSwf/Xp2ctgKt2FWsi4BBIoVp2P41braobwtrf75mRYM
	 k0aKvg3YDW8IQ==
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
Subject: [PATCH v3 11/19] KVM: x86: Inhibit deferred mwait_play_dead() WBINVD without WBINVD exit
Date: Mon, 28 Dec 2026 20:30:11 -0500
Message-ID: <20261229013019.4014719-12-tatashin@kernel.org>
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

Without WBINVD exiting, KVM must flush the previous physical CPU when
a vCPU with non-coherent DMA migrates. This runs with preemption
disabled, so wbinvd_on_cpu() uses smp_call_function_single() and cannot
reach a CPU parked in MWAIT. With WBINVD exiting, KVM can instead flush
dirty offline CPUs on demand during preemptible WBINVD emulation.

On CPUs without WBINVD exiting, inhibit deferral while a VM has
non-coherent DMA registered. This flushes any already-dirty offline CPUs
and ensures that a CPU going offline flushes its caches instead of
leaving them dirty in MWAIT.

When the VM loses its last non-coherent device, wait for an RCU grace
period if deferral is active so in-flight vCPU loads finish before
deferral resumes. Keep the wait per VM so re-enabling stays lockless
without risking a global 1-to-0 ABA race.

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 arch/x86/kvm/x86.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kvm/x86.c b/arch/x86/kvm/x86.c
index 8b07d582e7dc..411fb9c34183 100644
--- a/arch/x86/kvm/x86.c
+++ b/arch/x86/kvm/x86.c
@@ -10731,14 +10731,24 @@ static void kvm_noncoherent_dma_assignment_start_or_stop(struct kvm *kvm)
 
 void kvm_arch_register_noncoherent_dma(struct kvm *kvm)
 {
+	if (!kvm_x86_call(has_wbinvd_exit)())
+		smp_mwait_wbinvd_disable();
 	if (atomic_inc_return(&kvm->arch.noncoherent_dma_count) == 1)
 		kvm_noncoherent_dma_assignment_start_or_stop(kvm);
 }
 
 void kvm_arch_unregister_noncoherent_dma(struct kvm *kvm)
 {
-	if (!atomic_dec_return(&kvm->arch.noncoherent_dma_count))
+	bool inhibit = !kvm_x86_call(has_wbinvd_exit)();
+
+	if (!atomic_dec_return(&kvm->arch.noncoherent_dma_count)) {
 		kvm_noncoherent_dma_assignment_start_or_stop(kvm);
+		/* Drain per-VM; lockless global 1->0 grace periods race ABA. */
+		if (inhibit && smp_mwait_wbinvd_active())
+			synchronize_rcu();
+	}
+	if (inhibit)
+		smp_mwait_wbinvd_enable();
 }
 
 bool kvm_arch_has_noncoherent_dma(struct kvm *kvm)
-- 
2.98.0.rc2.307.g244b56dba8-goog


