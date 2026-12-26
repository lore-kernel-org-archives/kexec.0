Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35003606A31A
	for <kexec@archiver.kernel.org>; Sat, 26 Dec 2026 01:54:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XhnZtkJq;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OaZNBbC7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JWYRXy/zCHjXFtBBYBpmbPMMn3XLOycpa+Xyx9Lzxlw=; b=XhnZtkJqLi9IE3
	LmfXxV34qoqHR0N1I7v+HULHDX0GzWW4rPG5+SEJcMvFAXLTw70FoT/TIiIsq+Fhfb+gMt+JKrEYg
	xjx6F5ZGd5vZZlyZQGXOkvSbZ1I8/KwfEiTHRPRdwr8EreK641twHboR7cncEEaMaaLZg9zjjSNrm
	Gn9rnzLmvXbWXToTswnL/b37HOIMOUf9VXsWKdrJRPZxs32wlZd6NQz9QiVFR0IwB3XavLzP/EBty
	sdff2y/rvTn9Bf7xWGWk+7NE4h5Hf0jYUTNLMuxr0XELn7hNjILMaRy0fn6wwiCLKNbUvb76st+N/
	n5O51UNzcXbJDHAvr0GQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhGzd-0000000GuoA-3Pfy;
	Sat, 26 Dec 2026 01:54:45 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhGzb-0000000Guo2-2ARz
	for kexec@lists.infradead.org;
	Sat, 26 Dec 2026 01:54:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B3569605CB;
	Sat, 26 Dec 2026 01:54:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAF6C1F000D9;
	Sat, 26 Dec 2026 01:54:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798250082;
	bh=JWYRXy/zCHjXFtBBYBpmbPMMn3XLOycpa+Xyx9Lzxlw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OaZNBbC7MbFLvUFPzMTNrBJUaSOXxaNqRPgJRJTFR3tt+GK9ZzD+Cp5WmEUVvumsf
	 HdliuzL2D/J/tgXtN2FdyqqHF1bPoMXFs6y63f7TIhVXG1wb9ZQfS5Fote+zuwR3vE
	 YLSDIZReM6AUhZJQV0y21skbFZySB932hZuQQKKNuHpuJQ7bQ8ZqAj6WH5e2mJB82w
	 dJrQqov4ggSqijluRjMQ4TSSZ/Wyv/G7elmpILWpn2Bz7vRp8+A5hm+byJXk/1x0/H
	 2/FFvGS4oFljOcmHPTk5EagOjIGylQ80TdpligKLI0nbBIxR2YPApQjB/1qvBUULB2
	 vPv+Bb3E79kTg==
Message-ID: <sashiko-outbox-288594@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 4/5] powerpc/crash: Remove obsolete
 update_crash_fdt()
To: "Srikar Dronamraju" <srikar@linux.ibm.com>, "Madhavan Srinivasan" <maddy@linux.ibm.com>, "Michael
 Ellerman" <mpe@ellerman.id.au>, "Nicholas Piggin" <npiggin@gmail.com>,
 =?utf-8?b?Q2hyaXN0b3BoZSBMZXJveSAoQ1MgR1JPVVAp?= <chleroy@kernel.org>,
 =?utf-8?b?Uml0ZXNoIEhhcmphbmkgKElCTSk=?= <ritesh.list@gmail.com>, "Shrikanth
 Hegde" <sshegde@linux.ibm.com>
Cc: "Anushree Mathur" <anushree.mathur@linux.ibm.com>, "Sourabh Jain" <sourabhjain@linux.ibm.com>, "Shivang
 Upadhyay" <shivangu@linux.ibm.com>, "Jinjie Ruan" <ruanjinjie@huawei.com>, "Hari
 Bathini" <hbathini@linux.ibm.com>, kexec@lists.infradead.org, "Samir M" <samir@linux.ibm.com>
In-Reply-To: <20261226014100.240260-11-srikar@linux.ibm.com>
References: <20261226014100.240260-7-srikar@linux.ibm.com>
 <20261226014100.240260-11-srikar@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 01:54:41 +0000
X-BeenThere: kexec@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <kexec.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/kexec/>
List-Post: <mailto:kexec@lists.infradead.org>
List-Help: <mailto:kexec-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/kexec>,
 <mailto:kexec-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "kexec" <kexec-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] powerpc/crash: removing update_crash_fdt() leaves crash FDT
  permanently stale
--

commit 4c025a5ea3ce9315fab19fd524ab07a2888b3b3c
Author: Srikar Dronamraju <srikar@linux.ibm.com>

powerpc/crash: Remove obsolete update_crash_fdt()

This commit removes update_crash_fdt() and get_fdt_index() from crash.c
and skips CPU hotplug events in arch_crash_handle_hotplug_event(),
relying on DLPAR CPU hotplug to update the crash FDT directly via
crash_update_hotplug().

> diff --git a/arch/powerpc/kexec/crash.c b/arch/powerpc/kexec/crash.c
> index 0ef10e39ae491..605cd5e095d90 100644
> --- a/arch/powerpc/kexec/crash.c
> +++ b/arch/powerpc/kexec/crash.c

[ ... ]

> @@ -640,8 +578,11 @@ void arch_crash_handle_hotplug_event(struct kimage *=
image, void *arg)
>  	switch (image->hp_action) {
>  	case KEXEC_CRASH_HP_REMOVE_CPU:
>  	case KEXEC_CRASH_HP_ADD_CPU:
> -		update_crash_fdt(image);
> -		break;
> +		/*
> +		 * /cpus device-tree nodes only change via DLPAR, which is
> +		 * handled directly by crash_update_hotplug().
> +		 */
> +		return;

[Severity: Medium]
Can removing update_crash_fdt() leave the crash kernel FDT /cpus subtree
permanently stale when a DLPAR update is missed?

crash_update_hotplug() retries kexec_trylock() for about 100 ms and drops
the FDT update if __kexec_lock stays contended, deferring reconciliation.
kexec_file_load() holds __kexec_lock across update_cpus_node(), digest
calculation, and segment loading, which can exceed 100 ms:

CPU0                              CPU1
kexec_file_load()
  kexec_trylock()
  kimage_file_alloc_init()
    update_cpus_node()
                                  dlpar_cpu_add()
                                    pseries_add_processor()
                                      crash_update_hotplug()
                                        kexec_trylock() fails (~100 ms)
                                        return  <-- update dropped
  kexec_calculate_store_digests()
  kimage_load_segment()
  kexec_unlock()
                                    dlpar_online_cpu()
                                      arch_crash_handle_hotplug_event()
                                        return  <-- FDT stays stale

Previously, dlpar_online_cpu() triggered arch_crash_handle_hotplug_event()
-> update_crash_fdt(), rebuilding /cpus from of_root and healing any
missed update (including a DLPAR event racing with userspace kexec_load()).

Because ppc_crash_update_fdt() only applies incremental single-node
updates, later events cannot repair a missed CPU node until userspace
reloads kdump.  If the system panics on a missed DLPAR-added CPU, the
kdump kernel fails to boot because the crashing CPU is missing from FDT.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226014100.2402=
60-7-srikar@linux.ibm.com?part=3D4

