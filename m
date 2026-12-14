Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75F1E606A31D
	for <kexec@archiver.kernel.org>; Mon, 14 Dec 2026 08:48:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jZSREL2T;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eX+jI3iF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Cc:To:Subject:
	From:Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zUKOnrCDAWib9YKizgksc8eTYud/lHVpAwRTxfDRvV0=; b=jZSREL2TDYZxXK
	UiUnRwIQEbKnfLhIk4x8J9fVWYZJOP8WYgPfwdHf1y5FpM86JQwiwa8EDb35kFxwFPky2v3wzzk1W
	QXAPgX4Q0QvDN7QJF9Tc6+MCz5xcxU02hImPTFa4X6VjhTnyFO4XY4J61qW7+2rT6R4lr5rwctRzk
	ZnmkFnkPTrkzge6Gu6mukYcmT9sh7SpwSr7Ih1JpCI3A6N47Y/FphzZsRgYwWjxaY85Ai5k+rnElF
	fuxTgDXrQIy0Ap0VYaY/1WyfkRviE013nOwXTU2vJAqZKDcVLnUJYZFm65hU2j40aZtNrJQAJX78y
	2Sf5JU4PV0oN+z2ZWO8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1jD-00000006lCP-0vGD;
	Mon, 14 Dec 2026 08:48:15 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1jC-00000006lCI-0n01
	for kexec@lists.infradead.org;
	Mon, 14 Dec 2026 08:48:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 93932618F1;
	Mon, 14 Dec 2026 08:48:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A187C1F00936;
	Mon, 14 Dec 2026 08:48:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797238093;
	bh=zUKOnrCDAWib9YKizgksc8eTYud/lHVpAwRTxfDRvV0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eX+jI3iFQe8b0lKi25SxuOfNFqt/ZH8AIl8nl1ETjBao59ptI8MXsmPVST6Ma5UWy
	 OqE/Dm625jYFoJb3WVUMRvWQ5cZoHSvt5Ute1rpk5pi3Smk8Dg94HUNKB1w1bR7Djc
	 rZraB7NFHRLrSDQvG+9cB5z9xPlBaVIAKiE/LEgv0qoW/fYJSSnXBOlXKvn3rriRnI
	 TR1NEVuBVxfPQi1xJOXHQpKNr91zu2PoUqtU87Y49sCmkBdXNIGoinuhdh7XJdUDeS
	 xlTx9vTVfg9Lpk5q9FqLpGFqJC+ZuOjfkPzJETgBHnDHenm7UNUU9iN6J5bp88OCwE
	 LNpT6sIVYvn/w==
Message-ID: <sashiko-outbox-268155@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/4] powerpc/rtas: Add support for 64-bit RTAS
To: "Sourabh Jain" <sourabhjain@linux.ibm.com>, maddy@linux.ibm.com, mpe@ellerman.id.au, ritesh.list@gmail.com
Cc: npiggin@gmail.com, chleroy@kernel.org, shivangu@linux.ibm.com, hbathini@linux.ibm.com, mahesh@linux.ibm.com, adityag@linux.ibm.com, venkat88@linux.ibm.com, haren@linux.ibm.com, kexec@lists.infradead.org, baoquan.he@linux.dev, pratyush@kernel.org, akpm@linux-foundation.org
In-Reply-To: <20261214083544.156366-3-sourabhjain@linux.ibm.com>
References: <20261214083544.156366-1-sourabhjain@linux.ibm.com>
 <20261214083544.156366-3-sourabhjain@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 08:48:12 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] powerpc/rtas: inferring ABI mode from capability breaks kexec
  and fallback
- [High] powerpc/rtas: inconsistent ibm,rtas-64-capable check and OOB
  FDT read
- [High] powerpc/rtas: rtas_args_copy_64_32() writes via args->rets,
  breaking callers
- [High] powerpc/rtas: populate_rtas_args_64() sign-extends unsigned
  32-bit args
- [High] powerpc/rtas: global static rtas_args_64 races with unlocked
  and NMI callers
- [High] powerpc/rtas: __enter_rtas uses 64-bit ld on 4-byte int rtas_64
- [Medium] powerpc/rtas: missing 32-bit fallback on instantiate-rtas-64
  failure
- [Medium] powerpc/rtas: missing CONFIG_PPC64 guards break CONFIG_PPC32
  kernels
- [Medium] powerpc/rtas: non-local labels in __enter_rtas break kprobe
  blacklist
- [Medium] powerpc/rtas: cmpdi in __enter_rtas clobbers CR cleared for
  RTAS
--

commit 5205776d7f1b8b340b074e68b45ce45dc3507412
Author: Sourabh Jain <sourabhjain@linux.ibm.com>

powerpc/rtas: Add support for 64-bit RTAS

This commit adds 64-bit RTAS support on PowerPC when firmware advertises
the ibm,rtas-64-capable property, instantiating 64-bit RTAS via
instantiate-rtas-64, converting arguments through a 64-bit structure, and
setting MSR_SF on RTAS entry.

> diff --git a/arch/powerpc/kernel/prom_init.c b/arch/powerpc/kernel/prom_i=
nit.c
> index e8e071024da51..da3eb25f45f49 100644
> --- a/arch/powerpc/kernel/prom_init.c
> +++ b/arch/powerpc/kernel/prom_init.c
> @@ -1889,15 +1890,24 @@ static void __init prom_instantiate_rtas(void)
>  		return;
>  	}
> =20
> +	/* Check for rtas 64-bit support */
> +	if (prom_getprop(rtas_node, "ibm,rtas-64-capable",
> +			 &val, sizeof(val)) !=3D PROM_ERROR) {
> +		rtas_64 =3D 1;
> +		prom_debug("Node ibm,rtas-64-capable: %x\n", val);
> +	}

[Severity: High]
Is the ibm,rtas-64-capable property parsed consistently between
prom_instantiate_rtas() and early_init_dt_scan_rtas()?

prom_instantiate_rtas() treats mere presence of the property as true,
whereas early_init_dt_scan_rtas() calls of_get_flat_dt_prop() without a
length pointer and dereferences *val.  If ibm,rtas-64-capable is a
0-length boolean property, *val reads 4 bytes out of bounds in the FDT
and leaves rtas_64 zero when those bytes are zero.  Conversely, if it is
a 4-byte cell with value 0, prom_instantiate_rtas() instantiates 64-bit
RTAS while early_init_dt_scan_rtas() leaves rtas_64 zero, causing an ABI
mismatch.

Also, val is not cleared before prom_getprop() and prom_debug() prints
the raw __be32 val without be32_to_cpu().

[Severity: Medium]
Should 64-bit RTAS detection and entry be gated on CONFIG_PPC64?

prom_instantiate_rtas(), early_init_dt_scan_rtas(), and __do_enter_rtas()
all run on CONFIG_PPC32 kernels with CONFIG_PPC_RTAS enabled, but the
CONFIG_PPC32 enter_rtas() in rtas_entry.S ignores rtas_64 and always
enters RTAS in 32-bit mode.  Booting a 32-bit kernel on firmware that
advertises ibm,rtas-64-capable would pass struct rtas_args_64 to 32-bit
enter_rtas() and break RTAS calls.

>  	prom_printf("instantiating rtas at 0x%x...", base);
> =20
> +	const char *method =3D rtas_64 ? "instantiate-rtas-64" : "instantiate-r=
tas";
> +
>  	if (call_prom_ret("call-method", 3, 2, &entry,
> -			  ADDR("instantiate-rtas"),
> -			  rtas_inst, base) !=3D 0
> -	    || entry =3D=3D 0) {
> +			  ADDR(method), rtas_inst, base) !=3D 0 ||
> +			  entry =3D=3D 0) {
>  		prom_printf(" failed\n");
>  		return;
>  	}

[Severity: Medium]
Does this implement the 32-bit fallback described in the commit message?

If instantiate-rtas-64 fails or returns entry =3D=3D 0,
prom_instantiate_rtas() returns immediately without clearing rtas_64 or
retrying instantiate-rtas.  That skips reserve_mem() and writing
linux,rtas-base and linux,rtas-entry, leaving RTAS uninstantiated instead
of falling back to 32-bit RTAS.

[ ... ]

> diff --git a/arch/powerpc/kernel/rtas.c b/arch/powerpc/kernel/rtas.c
> index 8d81c1e7a8db1..9d56c503c9e54 100644
> --- a/arch/powerpc/kernel/rtas.c
> +++ b/arch/powerpc/kernel/rtas.c

[ ... ]

> @@ -569,6 +571,7 @@ static struct rtas_function rtas_function_table[] __r=
o_after_init =3D {
>   */
>  static DEFINE_RAW_SPINLOCK(rtas_lock);
>  static struct rtas_args rtas_args;
> +static struct rtas_args_64 rtas_args_64;

[Severity: High]
Can unlocked and NMI RTAS callers race on the single global rtas_args_64?

rtas_call_unlocked() callers (such as rtas_stop_self() and
fwnmi_release_errinfo()) bypass rtas_lock and rely on private
struct rtas_args buffers, but _do_enter_rtas_64() funnels every call
through the shared rtas_args_64:

CPU0                              CPU1
pseries_cpu_die()
  smp_query_cpu_stopped()
    rtas_call()
      lock(&rtas_lock)
      populate_rtas_args_64()
                                  rtas_stop_self()
                                    rtas_call_unlocked(...)
                                      populate_rtas_args_64()
                                        <-- clobbers rtas_args_64.token
      enter_rtas(__pa(&rtas_args_64))
        <-- executes stop-self while holding rtas_lock

This can deadlock the machine during CPU offline or corrupt arguments on
NMI/MCE reentrancy.  In addition, rtas_args_copy_64_32() reads the shared
rtas_args_64.nret and rtas_args_64.rets without clamping to args->nret,
allowing out-of-bounds copies under concurrent modification.  Using a
per-call struct rtas_args_64 and bounding the copy by args->nret would
preserve caller isolation.

> @@ -690,13 +693,48 @@ static const struct rtas_function *rtas_token_to_fu=
nction(s32 token)
>  	return NULL;
>  }
> =20
> +static void populate_rtas_args_64(struct rtas_args *args)
> +{
> +	int i;
> +
> +	rtas_args_64.token =3D cpu_to_be64((s64)(s32)be32_to_cpu(args->token));
> +	rtas_args_64.nargs =3D cpu_to_be64((s64)(s32)be32_to_cpu(args->nargs));
> +	rtas_args_64.nret  =3D cpu_to_be64((s64)(s32)be32_to_cpu(args->nret));
> +	rtas_args_64.rets  =3D &rtas_args_64.args[be32_to_cpu(args->nargs)];
> +
> +	for (i =3D 0; i < be32_to_cpu(args->nargs); ++i)
> +		rtas_args_64.args[i] =3D cpu_to_be64((s64)(s32)be32_to_cpu(args->args[=
i]));
> +
> +	for (i =3D 0; i < be32_to_cpu(args->nret); ++i)
> +		rtas_args_64.rets[i] =3D 0;
> +}

[Severity: High]
Will casting through (s64)(s32) corrupt unsigned 32-bit RTAS arguments?

Any 32-bit cell with bit 31 set is sign-extended to 0xffffffff8xxxxxxx in
rtas_args_64.  Callers routinely pass unsigned values with bit 31 set,
such as RTAS_EVENT_SCAN_ALL_EVENTS (0xffffffff), PCIe extended config
addresses from rtas_config_addr(), BUID_HI(buid), and physical buffer
addresses at or above 2 GiB, causing firmware to see bogus 64-bit values
or physical addresses.  Zero-extending with (u64)be32_to_cpu(...) avoids
sign extension.

> +static void rtas_args_copy_64_32(struct rtas_args *args)
> +{
> +	int i;
> +
> +	for (i =3D 0; i < (s32)be64_to_cpu(rtas_args_64.nret); ++i)
> +		args->rets[i] =3D cpu_to_be32((s32)be64_to_cpu(rtas_args_64.rets[i]));
> +}

[Severity: High]
Can writing through args->rets[i] here corrupt memory and drop syscall
return values?

In 32-bit RTAS, firmware writes outputs directly into
args->args[nargs + i] and never uses args->rets.  In
__fetch_rtas_last_error(), err_args.rets is left uninitialized on the
stack before do_enter_rtas(&rtas_args), so rtas_args_copy_64_32() writes
through a wild pointer and leaves err_args.args[2] stale.

In SYSCALL_DEFINE1(rtas), args.rets points to the stack-local args struct
before the shallow copy rtas_args =3D args; rtas_args_copy_64_32() writes
into the stack copy and the subsequent args =3D rtas_args overwrites those
outputs back to zero.  Writing to
args->args[be32_to_cpu(args->nargs) + i] bounded by
be32_to_cpu(args->nret) matches firmware behavior.

[ ... ]

> @@ -2086,6 +2124,10 @@ int __init early_init_dt_scan_rtas(unsigned long n=
ode,
>  	basep  =3D of_get_flat_dt_prop(node, "linux,rtas-base", NULL);
>  	entryp =3D of_get_flat_dt_prop(node, "linux,rtas-entry", NULL);
>  	sizep  =3D of_get_flat_dt_prop(node, "rtas-size", NULL);
> +	val    =3D of_get_flat_dt_prop(node, "ibm,rtas-64-capable", NULL);
> +
> +	if (val && *val)
> +		rtas_64 =3D 1;

[Severity: High]
Does deriving rtas_64 from ibm,rtas-64-capable break kexec and 32-bit
fallback?

prom_instantiate_rtas() does not record whether 32-bit or 64-bit RTAS was
actually instantiated in the device tree.  When an older kernel that
instantiated 32-bit RTAS on 64-bit-capable firmware kexecs or kdumps into
this kernel, early_init_dt_scan_rtas() still sees ibm,rtas-64-capable,
sets rtas_64 =3D 1, and invokes the 32-bit RTAS instance with
struct rtas_args_64 and MSR_SF set, crashing on the first RTAS call.

The same ABI mismatch happens if prom_instantiate_rtas() falls back to
32-bit RTAS, or if a 64-bit RTAS kernel kexecs into an older kernel that
only knows 32-bit RTAS.  Recording the instantiated mode in a Linux-owned
DT property would let the incoming kernel match the active RTAS ABI.

> diff --git a/arch/powerpc/kernel/rtas_entry.S b/arch/powerpc/kernel/rtas_=
entry.S
> index 6ce95ddadbcdb..df776f0103c9c 100644
> --- a/arch/powerpc/kernel/rtas_entry.S
> +++ b/arch/powerpc/kernel/rtas_entry.S

[ ... ]

> @@ -113,7 +117,18 @@ __enter_rtas:
>  	 * from the saved MSR value and insert into the value RTAS will use.
>  	 */
>  	extrdi	r0, r6, 1, 63 - MSR_HV_LG
> -	LOAD_REG_IMMEDIATE(r6, MSR_ME | MSR_RI)
> +
> +	LOAD_REG_ADDR(r7, rtas_64)	/* Load the address rtas_64 into r7 */
> +	ld      r8, 0(r7)               /* Load the value of rtas_64 from memor=
y into r8 */
> +	cmpdi   r8, 0                   /* Compare r8 with 0 (check if rtas_64 =
is zero) */

[Severity: High]
Does ld read 4 bytes past rtas_64?

rtas_64 is defined as a 4-byte int in rtas.c, so an 8-byte ld reads the
adjacent 4 bytes in .bss into r8.  On 32-bit RTAS systems where rtas_64
is 0, any non-zero value in those adjacent bytes makes cmpdi r8, 0
succeed and enters 32-bit RTAS with MSR_SF set.  Using lwz and cmpwi (or
making rtas_64 an 8-byte type) avoids the out-of-bounds load.

[Severity: Medium]
Does cmpdi r8, 0 clobber the Condition Register that enter_rtas just
cleared?

Earlier in enter_rtas, mtcr r0 zeroes CR as a workaround for RTAS
firmware that expects all CR bits to be clear on entry.  Executing cmpdi
here unconditionally sets a bit in CR0 before RFI_TO_KERNEL for both
32-bit and 64-bit RTAS calls.

> +	beq     no_sf_bit               /* Branch to no_sf_bit if rtas_64 is ze=
ro */
> +	LOAD_REG_IMMEDIATE(r6, MSR_ME | MSR_RI | MSR_SF)	/* r6 =3D ME|RI|SF */
> +	b       continue
> +
> +no_sf_bit:
> +	LOAD_REG_IMMEDIATE(r6, MSR_ME | MSR_RI)		/* r6 =3D ME|RI (NO SF bit in =
MSR) */
> +
> +continue:

[Severity: Medium]
Do the non-local labels no_sf_bit and continue break
_ASM_NOKPROBE_SYMBOL(__enter_rtas)?

Because GNU as emits non-local labels as ELF text symbols in kallsyms,
kprobe_add_ksym_blacklist() stops blacklisting __enter_rtas at
no_sf_bit.  That leaves the MSR_RI=3D0, mtspr SRR0/SRR1, and RFI_TO_KERNEL
sequence open to kprobes, where a probe would cause an unrecoverable
exception.  Using local assembler labels (such as numeric or .L labels)
keeps the entire sequence inside __enter_rtas.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214083544.1563=
66-1-sourabhjain@linux.ibm.com?part=3D2

