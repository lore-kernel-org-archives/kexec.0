Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E64F606A31D
	for <kexec@archiver.kernel.org>; Wed,  9 Dec 2026 09:48:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uLziMfHB;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q6m4vxc+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kc+f2kHDjn4IWRtacmZFv7mj9vCmJb8CEGTW4TGMaJc=; b=uLziMfHBbji/uU
	7MkSEP7OGj4v8gTr+jI7Ex2BcTGLZLcvmCMrjjJKTGqTI8yCCkUdMR/4OkNNamHnXW4fwzg2MiZpK
	74Fr7DxVTn3x9oEvW7PnKKG5XGh3N8W1CxbLou+ubnk7dZr/c5T28aQv8NX8ltmWdRqrpdCYLzJX0
	A2LTauLiRUzyIOggFNetD/rIplgRkKZBVou15hNpL1EVfQ3bmTGGlIUYeLGCCJ8q0YsmLQbwZqxve
	4tP+XwNE4KqSMBx3RQE2sTwcU6q0YiDIbis6aygktqmvbUdHct8yKBxs+6BvXHJrxR2B8E3NUkFaB
	ywY7HP+UgYXo5fuz0QMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEIC-0000000BS5f-45tM;
	Wed, 09 Dec 2026 09:48:57 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEI6-0000000BS3D-0Nfs
	for kexec@lists.infradead.org;
	Wed, 09 Dec 2026 09:48:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D4C0441717;
	Wed,  9 Dec 2026 09:48:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19E3A1F0092B;
	Wed,  9 Dec 2026 09:48:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796809729;
	bh=kc+f2kHDjn4IWRtacmZFv7mj9vCmJb8CEGTW4TGMaJc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q6m4vxc+QTGJdj/S5ii9qM6YYyoeC9X685IMqmUZeh1YczOFrEf1OGEHo7WwHYqhQ
	 qh+SZL6yKGkz/6wWUrBzHF5qkjb+akBoqK/bOht2z4isYeneJMpP71siHIv900BBJj
	 Rg4ND7AwPStJ6hZlTo1hmE3ElZGr0qmrlXOB/9Fdckr//L/0Yhk3NVts3tkvyoaR4b
	 U8dXr6XpnSOI5/N/YfhUNjyFUQ7gNl1gpnMzY0eEyYmqs/cbpg929E2nZ5uuiRUy+s
	 XRqttReXf+ybOyM6KQWiW5mg4/fogND15+pQoJX/iD6nLxgpIBmsvNP47ybTTCN0W0
	 bacvRu0qliMbQ==
Message-ID: <sashiko-outbox-258437@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/5] crash: Add crash_update_fdt() helper for
 architecture FDT updates
To: "Srikar Dronamraju" <srikar@linux.ibm.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Baoquan
 He" <baoquan.he@linux.dev>, "Mike Rapoport" <rppt@kernel.org>, "Pasha
 Tatashin" <pasha.tatashin@soleen.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Dave
 Young" <ruirui.yang@linux.dev>
Cc: "Michael Ellerman" <mpe@ellerman.id.au>, "Madhavan Srinivasan" <maddy@linux.ibm.com>, chleroy@kernel.org, "Sourabh
 Jain" <sourabhjain@linux.ibm.com>, "Chris Down" <chris@chrisdown.name>, "Nicholas
 Piggin" <npiggin@gmail.com>, "Hari Bathini" <hbathini@linux.ibm.com>, kexec@lists.infradead.org
In-Reply-To: <20261209092837.707973-8-srikar@linux.ibm.com>
References: <20261209092837.707973-7-srikar@linux.ibm.com>
 <20261209092837.707973-8-srikar@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 09:48:48 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] crash: unbounded kexec_trylock() loop under lock in
  crash_update_fdt()
- [High] crash: duplicate crash_update_fdt() stub in crash_core.h and
  kexec.h
- [Low] crash: FDT-specific crash_update_fdt() API in generic crash_core
--

commit d93d2734ac4620bd63fd4518646647024dc95ab6
Author: Srikar Dronamraju <srikar@linux.ibm.com>

crash: Add crash_update_fdt() helper for architecture FDT updates

This commit introduces crash_update_fdt() and an overridable
arch_crash_update_fdt() hook so architecture code can update a loaded
crash kernel's FDT under crash_hotplug_lock() and kexec_trylock().

> diff --git a/include/linux/crash_core.h b/include/linux/crash_core.h
> index bc087124cd78e..9c79eee0c7219 100644
> --- a/include/linux/crash_core.h
> +++ b/include/linux/crash_core.h
> @@ -38,6 +38,19 @@ static inline void arch_kexec_unprotect_crashkres(void=
) { }
>  static inline void arch_crash_handle_hotplug_event(struct kimage *image,=
 void *arg) { }
>  #endif
> =20
> +#ifndef arch_crash_update_fdt
> +/**
> + * arch_crash_update_fdt - Update the loaded crash kernel's FDT segment.
> + * @image: Active crash kimage (kexec_crash_image).
> + * @arg:   Architecture-specific opaque context passed from crash_update=
_fdt().
> + *
> + * Called under crash_hotplug_lock() and kexec_trylock() with crashkernel
> + * memory temporarily unprotected. Overrides should only update the FDT
> + * segment and must not modify image->hp_action or image->elfcorehdr_upd=
ated.
> + */
> +static inline void arch_crash_update_fdt(struct kimage *image, void *arg=
) { }
> +#endif

[Severity: Low]
As reported by Baoquan He on v1 [1], does an FDT-specific helper belong
in generic crash_core when only powerpc uses it?

crash_update_fdt() performs no FDT work itself; it only handles
crash_hotplug_lock(), kexec_trylock(), and crashkres protection.  A
generic callback-based wrapper in crash_core would keep internal kexec
locks private while keeping FDT handling confined to arch/powerpc.

[ ... ]

> diff --git a/include/linux/kexec.h b/include/linux/kexec.h
> index e21dcc316bf9e..25c96fc4c550c 100644
> --- a/include/linux/kexec.h
> +++ b/include/linux/kexec.h
> @@ -526,6 +526,7 @@ static inline void __crash_kexec(struct pt_regs *regs=
) { }
>  static inline void crash_kexec(struct pt_regs *regs) { }
>  static inline int kexec_should_crash(struct task_struct *p) { return 0; }
>  static inline int kexec_crash_loaded(void) { return 0; }
> +static inline void crash_update_fdt(void *arg) { }

[Severity: High]
Does this duplicate stub break the build when CONFIG_KEXEC_CORE is
disabled?

include/linux/kexec.h only includes linux/crash_core.h inside
CONFIG_KEXEC_CORE, while include/linux/crash_core.h defines its own
static inline crash_update_fdt() when CONFIG_CRASH_HOTPLUG is disabled.

Any file including both headers with CONFIG_KEXEC_CORE=3Dn fails to compile
with a redefinition error.  Commit "powerpc/pseries: Update crash FDT on
DLPAR CPU add/remove" in this series adds both includes to
arch/powerpc/platforms/pseries/hotplug-cpu.c, which builds without kexec.

Keeping a single stub in include/linux/crash_core.h (or including it
unconditionally from include/linux/kexec.h) would avoid the conflict.

[ ... ]

> diff --git a/kernel/crash_core.c b/kernel/crash_core.c
> index d0bd2d0cf8990..320863c769103 100644
> --- a/kernel/crash_core.c
> +++ b/kernel/crash_core.c
> @@ -731,6 +731,47 @@ static void crash_handle_hotplug_event(unsigned int =
hp_action, unsigned int cpu,
>  	crash_hotplug_unlock();
>  }
> =20
> +/**
> + * crash_update_fdt - Synchronize and invoke arch_crash_update_fdt().
> + * @arg: Architecture-specific opaque context forwarded to
> + *       arch_crash_update_fdt().
> + *
> + * Acquires crash_hotplug_lock() and kexec_trylock() (retrying briefly w=
hile
> + * !kexec_in_progress so concurrent kexec_load/kexec_file_load or memory=
 size
> + * queries do not drop FDT updates), unprotects crashkernel memory, invo=
kes
> + * arch_crash_update_fdt() if a hotplug-capable crash image is loaded, a=
nd
> + * re-protects crashkernel memory before releasing the locks.
> + */
> +void crash_update_fdt(void *arg)
> +{
> +	struct kimage *image;
> +
> +	crash_hotplug_lock();
> +	while (!kexec_trylock()) {
> +		if (kexec_in_progress)
> +			goto out;
> +		fsleep(1000);
> +	}

[Severity: High]
Can this unbounded kexec_trylock() loop under crash_hotplug_lock()
deadlock with kernel_kexec() and CPU hotplug?

Unlike crash_handle_hotplug_event(), crash_update_fdt() holds
__crash_hotplug_lock while waiting on __kexec_lock.  With
CONFIG_KEXEC_JUMP, kernel_kexec() holds __kexec_lock with
kexec_in_progress false and disables secondary CPUs:

CPU0                              CPU1
----                              ----
lock(&__crash_hotplug_lock)
                                  lock(&__kexec_lock)
while (!kexec_trylock())
  fsleep(1000)
                                  lock(&__crash_hotplug_lock)

 *** DEADLOCK ***

CPU0: crash_update_fdt()
CPU1: kernel_kexec() -> suspend_disable_secondary_cpus() ->
      crash_cpuhp_offline() -> crash_handle_hotplug_event()

Even without CONFIG_KEXEC_JUMP, a three-lock cycle is possible when
kexec_file_load() holds __kexec_lock and takes cpus_read_lock() while
CPU hotplug holds cpus_write_lock() and blocks on __crash_hotplug_lock.

The loop also has no retry bound, contradicting the "retrying briefly"
comment above it: while kexec_file_load() blocks on I/O, it polls at
~1 kHz in TASK_UNINTERRUPTIBLE sleep and stalls all crash hotplug
callbacks, and it reads kexec_in_progress without READ_ONCE().

Dropping crash_hotplug_lock() between retries and bounding the retry
count would avoid both the lock-order inversion and the unbounded stall.

[1] https://lore.kernel.org/r/axesSbdHevp1Qe6p@fedora

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209092837.7079=
73-7-srikar@linux.ibm.com?part=3D1

