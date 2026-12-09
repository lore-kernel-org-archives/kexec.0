Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EAF0606A31D
	for <kexec@archiver.kernel.org>; Wed,  9 Dec 2026 07:28:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iThGIkcU;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MDxT6XOn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8LMW5hIQhTEJAixfE60SafTngKWXp/6ryUUAqnjUk9A=; b=iThGIkcUQoRB4o
	MVJSadlwlcyNKTmff2TaVz+YVd9AiSuxT265cNFnQb9mLj1R1o4PmAdbK3b1SlsZmRp6W7GwrZutN
	DaYoZYN6vrgir4zU9DDSCkrqQ+4YsERDaa0kbtFXEYMnrOpC1ONp0G9mMf00YiD4fbI9ajjcXZqzk
	NTxb3wT9L7+jA5TbEiupbfz4GogO3wjv3i785Kup2zFZ5J4hHbq0uKjAx/AETNnm/FWH90KGcIBeO
	EldDZQVVbIStJUJw97wuhu5s/hgtwzdzEMO0HVj2b3n2DbJBfgjmN5pxQd+n15achpqfYIOxeBD18
	QSAcaMmKxRzzX0pdh9yQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbC66-0000000B4e1-3noq;
	Wed, 09 Dec 2026 07:28:18 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbC61-0000000B4d3-249y
	for kexec@lists.infradead.org;
	Wed, 09 Dec 2026 07:28:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 957C8611CF;
	Wed,  9 Dec 2026 07:28:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEA431F00A1D;
	Wed,  9 Dec 2026 07:28:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796801291;
	bh=8LMW5hIQhTEJAixfE60SafTngKWXp/6ryUUAqnjUk9A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MDxT6XOnUC/tEQg16H9+k2Ep5WT2us9RYM0v0rcpWmkjNH8720/GhLvmhvSh9xca0
	 UpBFJlGifbjr/LHyrmm+LidEcX54F6v898ytp6aTQ8gjSRqoailXVwaNBr4oBgC1Wb
	 6foh9i/2T7HcOp4csrhtjRnEjYk73Ku+ZhELh7Nz1yR11aKh78ZpbQTiKi/LN8FPq+
	 k5q78bPzdd6sMj8z+IIy1qbhEa/jfJWzrGulPGchGVbUiXH77Ii9Vt3FIRzac/oeAr
	 4ou4zTRycczGaI0SzeC30FjyAhYyfyaCFTVcdev2W3wI3080JOEUs8StnUtB/DtWh5
	 /PikAAnt4EXGA==
Message-ID: <sashiko-outbox-258247@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] kexec: avoid losing kdump when panicking during a kexec
 reboot
To: "Chris Down" <chris@chrisdown.name>, "Baoquan He" <baoquan.he@linux.dev>, "Mike
 Rapoport" <rppt@kernel.org>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Pasha Tatashin" <pasha.tatashin@soleen.com>, "Pratyush
 Yadav" <pratyush@kernel.org>, "Dave Young" <ruirui.yang@linux.dev>, kexec@lists.infradead.org, vschneid@redhat.com, sourabhjain@linux.ibm.com, srikar@linux.ibm.com, kernel-team@meta.com
In-Reply-To: <82aad498df79af288947b49d4f4d4a99ae1dd3a7.1796800197.git.chris@chrisdown.name>
References: <82aad498df79af288947b49d4f4d4a99ae1dd3a7.1796800197.git.chris@chrisdown.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 07:28:10 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] kexec: normal machine_kexec_prepare() races with
  __crash_kexec()
- [Medium] kexec: kernel_kexec() can race with __crash_kexec() in
  machine_kexec()
--

commit 8181e56293f206006191ddffdc565f86d23d73d4
Author: Chris Down <chris@chrisdown.name>

kexec: avoid losing kdump when panicking during a kexec reboot

This commit adds a separate NMI-safe atomic lock, __kexec_crash_lock, to
serialize kexec_crash_image accesses so that __crash_kexec() no longer
shares __kexec_lock with kernel_kexec() and normal kexec image loads.

> diff --git a/kernel/crash_core.c b/kernel/crash_core.c
> index d0bd2d0cf8990..dcc5e7acac88e 100644
> --- a/kernel/crash_core.c
> +++ b/kernel/crash_core.c
> @@ -126,7 +126,7 @@ static void crash_cma_clear_pending_dma(void)
>   */
>  void __noclone __crash_kexec(struct pt_regs *regs)
>  {
> -	/* Take the kexec_lock here to prevent sys_kexec_load
> +	/* Take the kexec_crash_lock here to prevent sys_kexec_load
>  	 * running on one cpu from replacing the crash kernel
>  	 * we are using after a panic on a different cpu.
>  	 *
> @@ -134,7 +134,7 @@ void __noclone __crash_kexec(struct pt_regs *regs)
>  	 * of memory the xchg(&kexec_crash_image) would be
>  	 * sufficient.  But since I reuse the memory...
>  	 */
> -	if (kexec_trylock()) {
> +	if (kexec_crash_trylock()) {
>  		if (kexec_crash_image) {
>  			struct pt_regs fixed_regs;
> =20
> @@ -144,7 +144,7 @@ void __noclone __crash_kexec(struct pt_regs *regs)
>  			crash_cma_clear_pending_dma();
>  			machine_kexec(kexec_crash_image);
>  		}
> -		kexec_unlock();
> +		kexec_crash_unlock();
>  	}
>  }
>  STACK_FRAME_NON_STANDARD(__crash_kexec);

[Severity: Medium]
Can __crash_kexec() now race with kernel_kexec() once a normal kexec reboot
reaches machine_shutdown() and machine_kexec()?

CPU0                              CPU1
kernel_kexec()
  kexec_trylock()
  ...
  syscore_shutdown()
                                  vpanic()
                                    __crash_kexec()
                                      kexec_crash_trylock()
  machine_shutdown()                  machine_crash_shutdown()
  machine_kexec(kexec_image)          machine_kexec(kexec_crash_image)
                                        <-- concurrent machine_kexec()

Before this patch, both paths serialized on __kexec_lock.  Because
kernel_kexec() never acquires __kexec_crash_lock, a panic on another CPU
during late shutdown can enter machine_kexec(kexec_crash_image) while CPU0
is running machine_kexec(kexec_image).

On powerpc64, for example, once __crash_kexec() sets crashing_cpu, normal
default_machine_kexec() skips kexec_prepare_cpus() and both CPUs overwrite
the single global kexec_paca and execute on the shared static kexec_stack
(s390, LoongArch, and RISC-V have similar shared-state or mutual-stop races
in machine_kexec()).

Acquiring kexec_crash_trylock() in kernel_kexec() just before
machine_shutdown() (and around machine_kexec() on the KEXEC_JUMP path) would
keep the two paths mutually exclusive past the point of no return.

[ ... ]

> diff --git a/kernel/kexec.c b/kernel/kexec.c
> index 90756dc6339b0..152c0c88e43c7 100644
> --- a/kernel/kexec.c
> +++ b/kernel/kexec.c
> @@ -103,6 +103,12 @@ static int do_kexec_load(unsigned long entry, unsign=
ed long nr_segments,
>  	if (!kexec_trylock())
>  		return -EBUSY;
> =20
> +	/* Keep a panic from using the crash image while it is replaced */
> +	if ((flags & KEXEC_ON_CRASH) && !kexec_crash_trylock()) {
> +		kexec_unlock();
> +		return -EBUSY;
> +	}
> +
>  #ifdef CONFIG_CRASH_DUMP
>  	if (flags & KEXEC_ON_CRASH) {
>  		dest_image =3D &kexec_crash_image;

[Severity: Medium]
Can a normal kexec load now race with __crash_kexec() inside
machine_kexec_prepare()?

CPU0                              CPU1
do_kexec_load(..., flags=3D0)
  kexec_trylock()
  machine_kexec_prepare()
    memcpy(KEXEC_CONTROL_CODE, ...)
                                  vpanic()
                                    __crash_kexec()
                                      kexec_crash_trylock()
                                      crash_smp_send_stop()
                                      machine_kexec(kexec_crash_image)
                                        <-- jumps to partial trampoline

Both do_kexec_load() and kexec_file_load() now skip kexec_crash_trylock()
for non-crash images.  On LoongArch, machine_kexec_prepare() unconditionally
overwrites the fixed global KEXEC_CMDLINE_ADDR and KEXEC_CONTROL_CODE
buffers shared with kexec_crash_image:

arch/loongarch/kernel/machine_kexec.c:machine_kexec_prepare() {
	...
	kimage->control_code_page =3D virt_to_page((void *)KEXEC_CONTROL_CODE);

	reboot_code_buffer =3D (unsigned long)page_address(kimage->control_code_pa=
ge);
	memcpy((void *)reboot_code_buffer, relocate_new_kernel, relocate_new_kerne=
l_size);
	...
}

If another CPU panics mid-copy and stops CPU0 via crash_smp_send_stop(),
__crash_kexec() can enter machine_kexec(kexec_crash_image) with a partially
overwritten relocation trampoline or command line.  MIPS with
CONFIG_UHI_BOOT has a similar race in uhi_machine_kexec_prepare(), which
mutates shared kexec_args[] without __kexec_crash_lock held.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/82aad498df79af28894=
7b49d4f4d4a99ae1dd3a7.1796800197.git.chris@chrisdown.name?part=3D1

