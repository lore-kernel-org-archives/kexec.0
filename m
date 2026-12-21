Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A656606A68D
	for <kexec@archiver.kernel.org>; Mon, 21 Dec 2026 21:38:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3Lxu93Fl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:To:
	From:Subject:Cc:Message-Id:Date:Content-Type:Content-Transfer-Encoding:
	Mime-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/WIgiRpdzyWfyTKTiKY/ZFJkQZQ94efxuBeY1imrrkA=; b=3Lxu93FlBGuvxg
	4RMZeStps0HFfD6899DwhW9LgLz2RzFFz90FSTdAwAfGvR5aw6NJoL5/7qdbGA7h7IUHvFp+byC10
	xH3YykGjbM+0s0AN/c41N2oolqn6oyjlYC3plVsefMFDbF3FGGmS5CFf0ZOY0lDakq0baxIhF/9vz
	EbiSD51rQPSbEoo4PSc6b2HeTdftc5LCjcObvxHfsyxfYQeMsf23b0TsRlYN+NJuCWShivaXvJkul
	zT/CmkpOjHj+25MzJu9E6wMOd5yEJpNrBngrhF1wJ+Q288VjcM5cguAl8t/R9mCktarTiSAttExKW
	Lq1qsaGL63ZKWhZgZO/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfl5o-00000009FeG-3RLX;
	Mon, 21 Dec 2026 21:38:52 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfl5m-00000009Fe9-3Evt
	for kexec@lists.infradead.org;
	Mon, 21 Dec 2026 21:38:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2C416418AF;
	Mon, 21 Dec 2026 21:38:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADCE71F000D9;
	Mon, 21 Dec 2026 21:38:49 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 16:38:49 -0500
Message-Id: <DNQQI7O8DQDK.WYPUYOT0H5XU@soleen.com>
Cc: <kexec@lists.infradead.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] kho: use pr_warn() for non-fatal bootmem reservation
 failures
From: <pasha.tatashin@soleen.com>
To: "Phineas Su" <pohaotw@gmail.com>, "Mike Rapoport" <rppt@kernel.org>,
 "Pasha Tatashin" <pasha.tatashin@soleen.com>, "Pratyush Yadav"
 <pratyush@kernel.org>
X-Mailer: aerc 0.22.1-11-g2477b438ad1f-dirty
References: <20261219193734.15999-1-pohaotw@gmail.com>
In-Reply-To: <20261219193734.15999-1-pohaotw@gmail.com>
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,TRACKER_ID autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat Dec 19, 2026 at 2:37 PM EST, Phineas Su wrote:
> With CONFIG_KEXEC_HANDOVER_ENABLE_DEFAULT=3Dy, KHO is enabled by default
> and kho_reserve_bootmem() reserves the lowmem, global and per-node
> bootmem areas on every boot.
>
> If any of these reservations fails, KHO is disabled and boot continues
> normally; the err_disable_kho path reports that with pr_warn(). The
> individual failure messages before it, however, use pr_err(), so the
> fallback of an optional feature shows up as a kernel error (e.g. in
> "journalctl -p err") on every boot of an affected machine.
>
> This was seen on a 16 GiB laptop running a distribution kernel, where
> crashkernel=3D reserves 512 MiB at 0x40000000-0x5fffffff and the lowmem
> reservation fails (messages from a v7.0-based kernel, before "scratch"
> was renamed to "bootmem"):
>
>   KHO: Failed to reserve lowmem scratch buffer
>   KHO: Failed to reserve scratch area, disabling kexec handover
>
> Use pr_warn() for all reservation failures in kho_reserve_bootmem() so
> that their severity matches the fallback message.
>
> This problem was found, and the change drafted, with the help of an AI
> coding assistant (Google Antigravity) while auditing the boot log of the
> affected machine.
>
> Signed-off-by: Phineas Su <pohaotw@gmail.com>

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>=20

> ---
>
> Notes:
>     Testing: Built and boot-tested on MSI GE62 6QD (liveupdate/next
>     13278f869c76, 7.4.0-rc4-test-kho+) with kho_bootmem=3D4G,256M,256M to
>     trigger the lowmem reservation failure path. Confirmed "journalctl -k
>     -b 0 -p err" reports zero KHO errors, while "-p warning..warning" log=
s
>     both "KHO: Failed to reserve lowmem bootmem" and "KHO: Failed to
>     reserve bootmem, disabling kexec handover" at KERN_WARNING and KHO
>     cleanly falls back to disabled.
>
>  kernel/liveupdate/kho_core.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
>
> diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
> index 15fb892a4..8408986d2 100644
> --- a/kernel/liveupdate/kho_core.c
> +++ b/kernel/liveupdate/kho_core.c
> @@ -899,7 +899,7 @@ static void __init kho_reserve_bootmem(void)
>  	size =3D max_nr_bootmem * sizeof(*kho_bootmem);
>  	kho_bootmem =3D memblock_alloc(size, PAGE_SIZE);
>  	if (!kho_bootmem) {
> -		pr_err("Failed to reserve bootmem array\n");
> +		pr_warn("Failed to reserve bootmem array\n");
>  		goto err_disable_kho;
>  	}
> =20
> @@ -909,14 +909,14 @@ static void __init kho_reserve_bootmem(void)
>  	 */
>  	if (kho_reserve_bootmem_area(bootmem_size_lowmem, ARCH_LOW_ADDRESS_LIMI=
T,
>  				     NUMA_NO_NODE)) {
> -		pr_err("Failed to reserve lowmem bootmem\n");
> +		pr_warn("Failed to reserve lowmem bootmem\n");
>  		goto err_free_bootmem_desc;
>  	}
> =20
>  	/* reserve large contiguous area for allocations without nid */
>  	if (kho_reserve_bootmem_area(bootmem_size_global,
>  				     MEMBLOCK_ALLOC_ACCESSIBLE, NUMA_NO_NODE)) {
> -		pr_err("Failed to reserve global bootmem\n");
> +		pr_warn("Failed to reserve global bootmem\n");
>  		goto err_free_bootmem_areas;
>  	}
> =20
> @@ -927,7 +927,7 @@ static void __init kho_reserve_bootmem(void)
>  	for_each_node_state(nid, N_MEMORY) {
>  		if (kho_reserve_bootmem_area(bootmem_size_node[nid],
>  					     MEMBLOCK_ALLOC_ACCESSIBLE, nid)) {
> -			pr_err("Failed to reserve nid %d bootmem\n", nid);
> +			pr_warn("Failed to reserve nid %d bootmem\n", nid);
>  			goto err_free_bootmem_areas;
>  		}
>  	}
>
> base-commit: 13278f869c76f01ab1a6f6c694f718d9f487bd68

--=20
Pasha

