Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7041606A31D
	for <kexec@archiver.kernel.org>; Tue,  8 Dec 2026 06:44:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k1WPNH3U;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EukwShg3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NnYqQ3GcFBL68y2yEvpV4nikEEQJOBc/mg1zSM7cuco=; b=k1WPNH3U4oCkLG
	nFOuAktwm6VoL2vT5RZo14R+dWdR4eLr4kO6CBZcuNjyy/1SVTRz1PSZPEjcMkEyJQF2vgn65sCr/
	ccs0vnYpvkPOgxeoroe8I1IWg6Yj6jTNu23K8CCiabWgjMV9BH/5cQ8AEjoRXSrUPtYOJ49N0HpB2
	XBLqmDhzoIgVb87G2Aqn4K59ecK436WCZXZK8o4HWBBo0SL2VRZfXxtS9c1ooAGaa2seWnEehFc4S
	COVSNf5uNPWfohgWTfys0kofw6q6ZEbhuhKGMIbPxf47+Yvgd/giIIiFOlmKYD6xwL8OqKt7fc3Fd
	5UUX6bmcHeVri03QXKtQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaowH-00000008JRx-1qmj;
	Tue, 08 Dec 2026 06:44:37 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaowF-00000008JRr-0Idi
	for kexec@lists.infradead.org;
	Tue, 08 Dec 2026 06:44:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B7F424019A;
	Tue,  8 Dec 2026 06:44:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10A861F00936;
	Tue,  8 Dec 2026 06:44:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796712274;
	bh=NnYqQ3GcFBL68y2yEvpV4nikEEQJOBc/mg1zSM7cuco=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EukwShg3Cv5XIVkwjGKGBMSUl7PsUe3+FgnY8m0BoHs/D5YIJmCdMxOARM/ijdwyS
	 BNevb1b5sFR5EoCpJlAeyY2yV+UgOAgpg0ccxww5nPXJ04+/FnLkygxM9xdEY65l7G
	 wKgr+nUH2faHCugqVFPnZFTcIOesZq00yRLL9nd+GGmjTaxAKgWz6ExHeLIeFIpCxL
	 5OcSYbmBEIzy9DsVFtanOL7eP3E6Zn7LJbVatQk+VtlRbN4sfV/bGq/U0OA9CqVtXA
	 TtdaN6ZM4r3tPmDWXp14n49vaIvCEgA9J+Tk0eK8yraXLaEcaVMOKahPf+0ys2PAC1
	 Dn1KmtwuBWK/Q==
Message-ID: <sashiko-outbox-255882@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/5] crash: Add crash_update_fdt() helper for
 architecture FDT updates
To: "Srikar Dronamraju" <srikar@linux.ibm.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Baoquan
 He" <baoquan.he@linux.dev>, "Mike Rapoport" <rppt@kernel.org>, "Pasha
 Tatashin" <pasha.tatashin@soleen.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Dave
 Young" <ruirui.yang@linux.dev>
Cc: "Michael Ellerman" <mpe@ellerman.id.au>, "Madhavan Srinivasan" <maddy@linux.ibm.com>, chleroy@kernel.org, "Sourabh
 Jain" <sourabhjain@linux.ibm.com>, "Nicholas Piggin" <npiggin@gmail.com>, "Hari
 Bathini" <hbathini@linux.ibm.com>, kexec@lists.infradead.org
In-Reply-To: <20261208062522.536576-8-srikar@linux.ibm.com>
References: <20261208062522.536576-7-srikar@linux.ibm.com>
 <20261208062522.536576-8-srikar@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 06:44:33 +0000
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] crash: crash_update_fdt() drops FDT updates on
  kexec_trylock() contention
- [Medium] crash: missing !CONFIG_KEXEC_CORE stub for crash_update_fdt()
  in kexec.h
- [Low] crash: crash_update_fdt() misses kexec_in_progress check and
  misstates lock
- [Low] crash: crash_update_fdt() bypasses hotplug_support check in
  file_mode
--

commit 4051e4e22194c49d98d202091dc82fed63eda3d2
Author: Srikar Dronamraju <srikar@linux.ibm.com>

crash: Add crash_update_fdt() helper for architecture FDT updates

This commit introduces crash_update_fdt() and an overridable
arch_crash_update_fdt() hook so architecture code can update a loaded
crash kernel's FDT segment under crash_hotplug_lock() and
kexec_trylock().

> diff --git a/include/linux/crash_core.h b/include/linux/crash_core.h
> index bc087124cd78e..9c79eee0c7219 100644
> --- a/include/linux/crash_core.h
> +++ b/include/linux/crash_core.h
[ ... ]
> @@ -98,6 +111,22 @@ static inline void crash_save_cpu(struct pt_regs *reg=
s, int cpu) {};
>  static inline int kimage_crash_copy_vmcoreinfo(struct kimage *image) { r=
eturn 0; };
>  #endif /* CONFIG_CRASH_DUMP*/
> =20
> +#ifdef CONFIG_CRASH_HOTPLUG
> +/**
> + * crash_update_fdt - Synchronize and invoke arch_crash_update_fdt().
> + * @arg: Architecture-specific opaque context forwarded to
> + *       arch_crash_update_fdt().
> + *
> + * Acquires crash_hotplug_lock() (a mutex, so callers must be in a sleep=
able
> + * context) and kexec_trylock(), unprotects crashkernel memory, invokes
> + * arch_crash_update_fdt() if a hotplug-capable crash image is loaded, a=
nd
> + * re-protects crashkernel memory before releasing the locks.
> + */
> +void crash_update_fdt(void *arg);
> +#else
> +static inline void crash_update_fdt(void *arg) { }
> +#endif

[Severity: Medium]
Does this break builds when CONFIG_KEXEC_CORE=3Dn for callers that include
linux/kexec.h?

include/linux/kexec.h only includes asm/kexec.h and linux/crash_core.h
under #ifdef CONFIG_KEXEC_CORE, and its #else block provides no-op stubs
for __crash_kexec(), crash_kexec(), kexec_should_crash(), and
kexec_crash_loaded(), but omits crash_update_fdt().

If a caller works around that by including linux/crash_core.h directly
before asm/kexec.h, the static inline fallback for arch_crash_update_fdt()
collides with the architecture's non-static declaration when
CONFIG_CRASH_HOTPLUG=3Dy.  Adding a static inline crash_update_fdt() stub to
the !CONFIG_KEXEC_CORE section of include/linux/kexec.h would avoid this.

> diff --git a/kernel/crash_core.c b/kernel/crash_core.c
> index d0bd2d0cf8990..7d12157c1ce67 100644
> --- a/kernel/crash_core.c
> +++ b/kernel/crash_core.c
> @@ -731,6 +731,43 @@ static void crash_handle_hotplug_event(unsigned int =
hp_action, unsigned int cpu,
>  	crash_hotplug_unlock();
>  }
> =20
> +void crash_update_fdt(void *arg)
> +{
> +	struct kimage *image;
> +
> +	crash_hotplug_lock();
> +	/*
> +	 * kexec_load and kexec_file_load serialize on crash_hotplug_lock()
> +	 * before acquiring kexec_lock, so kexec_trylock() only fails if a
> +	 * kexec reboot or crash dump is already in progress.
> +	 */
> +	if (!kexec_trylock()) {

[Severity: Medium]
Can crash_update_fdt() drop FDT updates whenever __kexec_lock is held by
another path?

__crash_hotplug_lock is file-static in kernel/crash_core.c and is not
acquired by do_kexec_load(), SYSCALL_DEFINE5(kexec_file_load),
crash_get_memory_size(), or crash_shrink_memory().  All of them call
kexec_trylock() directly, so the comment's serialization assumption does
not hold:

CPU0                              CPU1
kexec_file_load(...)
  kexec_trylock()
  ... (builds crash FDT)
                                  crash_update_fdt()
                                    crash_hotplug_lock()
                                    kexec_trylock()  <-- update dropped
  kexec_unlock()

A concurrent read of world-readable /sys/kernel/kexec_crash_size
(crash_get_memory_size()) can trigger the same failure, leaving
kexec_crash_image with a stale FDT.  Conversely, if crash_update_fdt()
acquires __kexec_lock first, a concurrent kexec_load() or kexec_file_load()
returns -EBUSY instead of serializing.

> +		pr_err("kexec_trylock() failed, unable to update crash FDT\n");
> +		goto out;
> +	}

[Severity: Low]
Should this log be guarded by !kexec_in_progress and use pr_info() like
crash_check_hotplug_support() and crash_handle_hotplug_event()?

kernel_kexec() holds __kexec_lock and sets kexec_in_progress before
kernel_restart_prepare(), so a concurrent DLPAR CPU hotplug event during
a normal kexec reboot can reach crash_update_fdt() and emit a spurious
pr_err().

> +
> +	image =3D kexec_crash_image;
> +	if (!image)
> +		goto unlock;
> +
> +	if (!image->file_mode && !image->hotplug_support)
> +		goto unlock;

[Severity: Low]
Is the !image->file_mode check needed here instead of gating solely on
!image->hotplug_support?

SYSCALL_DEFINE5(kexec_file_load) already sets image->hotplug_support via
arch_crash_hotplug_support(), and both crash_check_hotplug_support() and
crash_handle_hotplug_event() check image->hotplug_support directly.
Bypassing image->hotplug_support in file_mode contradicts the kernel-doc
for crash_update_fdt() and would ignore an architecture's
arch_crash_hotplug_support() opt-out for file-mode crash images.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208062522.5365=
76-7-srikar@linux.ibm.com?part=3D1

