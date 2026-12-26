Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1038606A31A
	for <kexec@archiver.kernel.org>; Sat, 26 Dec 2026 21:26:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=n1pl2dp9;
	dkim=pass (2048-bit key, unprotected) header.d=atomlin.com header.i=@atomlin.com header.a=rsa-sha256 header.s=purelymail1 header.b=gSq+f3vq;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=VV4tALfr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1WlKufrmiZoQRqGbcbkkBL0Cc4YPr2kRmAmerFnk1jI=; b=n1pl2dp9+DuW4iDC3oqPQq43Y7
	1AYn+aDBgqq5iRmVCp1Ic4P4DvCV6R87k5DgzmdryYcNJxA5heIDW2/9ov+O6CumHD1fyf6HCypkv
	gwlXRHJ/uxzchQN5nd5xdX3as2EoJiVEeKDVn0cpY0B8LmDkK3YDKlIR75ELan6pTXls4TNKnROCL
	R0DwMF9zZToM7fUx61uQt1qAIpFpAD0AV/rbvSzGI2CrM+gDeAC1w8rj1Xe+g2Qy6nAAYJ2sQ/bJo
	Ear+l+QVHNCfO98QA9l5f4YngI5vilwAEhOSlji7joHNP89/Koa9Tb5aU7xFePvXrzGPYiwekKOv2
	a1VmNzTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhZHG-00000000DqH-1gcZ;
	Sat, 26 Dec 2026 21:26:10 +0000
Received: from sendmail.purelymail.com ([34.202.193.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhZHD-00000000Dpv-3NaD
	for kexec@lists.infradead.org;
	Sat, 26 Dec 2026 21:26:09 +0000
DKIM-Signature: a=rsa-sha256; b=gSq+f3vqZdg8OiTd8U0M2DkFDdylZqM5CONCZ7hfLzdJXfSNBhOqLNmwNijPJ3j0Rnd8MW0ne+YVuqcQBoH94/zbYc4OSfyI+nQGphOY2AUZAmRvRE7ES+p37OR1diNKnnQV5SVqzs5S6GV3ozU/J9KjoDxZh34R8sLSsM33XCSoFlFYDeadzM+zA6ucDJo47fBH0kbtRxkSIMoPtuA1B+Txh/q6kR0aMIsx7fNNCPeOLSsXPAaJfQDNnLvmHJMT+1JbBusU7odSzmiMA9laF6UsnNDdoMcMywnuWEJ+b0d7ERVHYkoZEghwHMVEh30q274Kq1qktOTGdN2DAWnEWw==; s=purelymail1; d=atomlin.com; v=1; bh=KLne1+cq7ddI+PKYVethQrRJE9HLhFXjc+uSt20YyVw=; h=Received:Date:From:To:Subject:Message-ID;
DKIM-Signature: a=rsa-sha256; b=VV4tALfrX3LARRYkKybjYjlgNirgEq2OnQfiwVy5FtQxr4j53Ru7V4CIR3D3XuC1xR3ch5LV2WNOyI7mAREqla5s30AkoNGJeAJUxgdg1IRyO03/pPTZ5xlRJQpOUJ+YfTCmJhDUfVfrgdKbMH2s8lMGn9uYKZpanB0gxRg9L6h/EiZHsGeZdC71KhTCZuCH7u8llujg+U8bO8T3pacED8o4LAjECuxkAJxi6mEwX2EEUsSz3lSzyAuvazcqEVEpIwpIRrKrudgwiG9RQVEWDbH8Hj3+TQdXphC9Q/VCGpI6YkZB2yFzeHJ3OnCt8JH2ztYsFcm0mF2dSC+9KOhWoQ==; s=purelymail1; d=purelymail.com; v=1; bh=KLne1+cq7ddI+PKYVethQrRJE9HLhFXjc+uSt20YyVw=; h=Feedback-ID:Received:Date:From:To:Subject:Message-ID;
Feedback-ID: 1802931:67223:null:purelymail
X-Pm-Original-To: kexec@lists.infradead.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -1536336880;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Sat, 26 Dec 2026 21:24:56 +0000 (UTC)
Date: Sat, 26 Dec 2026 16:24:55 -0500
From: Aaron Tomlin <atomlin@atomlin.com>
To: Petr Mladek <pmladek@suse.com>
Cc: john.ogness@linutronix.de, rostedt@goodmis.org, 
	senozhatsky@chromium.org, mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, 
	vincent.guittot@linaro.org, dietmar.eggemann@arm.com, bsegall@google.com, mgorman@suse.de, 
	vschneid@redhat.com, kprateek.nayak@amd.com, akpm@linux-foundation.org, 
	baoquan.he@linux.dev, rppt@kernel.org, pasha.tatashin@soleen.com, pratyush@kernel.org, 
	ruirui.yang@linux.dev, david@kernel.org, ljs@kernel.org, liam@infradead.org, 
	vbabka@kernel.org, surenb@google.com, mhocko@suse.com, kees@kernel.org, 
	anna-maria@linutronix.de, frederic@kernel.org, tglx@kernel.org, mhiramat@kernel.org, 
	mathieu.desnoyers@efficios.com, brendan.jackman@linux.dev, hannes@cmpxchg.org, ziy@nvidia.com, 
	bigeasy@linutronix.de, clrkwllms@kernel.org, linux-kernel@vger.kernel.org, 
	kexec@lists.infradead.org, linux-mm@kvack.org, linux-trace-kernel@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev
Subject: Re: [RFC PATCH v2 4/5] printk, tracing: Support console flush
 suppression and tail pinning
Message-ID: <svarx5jwxnca52sekdv3ostsocdavilamj24frhpjsgwuije7y@gcavjc6bt6nl>
References: <20261103024453.922373-1-atomlin@atomlin.com>
 <20261103024453.922373-5-atomlin@atomlin.com>
 <avs4igB_mEc9U-Yw@pathway.suse.cz>
 <avtgx3WkeDvn7zoK@pathway.suse.cz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <avtgx3WkeDvn7zoK@pathway.suse.cz>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_132607_944866_F9634BA9 
X-CRM114-Status: GOOD (  38.58  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 16, 2026 at 09:00:07PM +0100, Petr Mladek wrote:
> On Mon 2026-11-16 18:08:31, Petr Mladek wrote:
> > On Mon 2026-11-02 21:44:52, Aaron Tomlin wrote:
> > >     2.  Ring buffer tail pinning
> > > 
> > >         Provide printk_mark_panic_start(), printk_clear_panic_start(),
> > >         printk_freeze_tail(bool), and printk_is_tail_full(). Recording
> > >         the next reserved sequence number at the start of a crash (or
> > >         clamping to prb_first_valid_seq(prb) if the crash output itself
> > >         already wrapped the buffer) allows data_make_reusable() and
> > >         desc_push_tail() to continue recycling older pre-crash records
> > >         while refusing to advance the tail past the pinned crash
> > >         sequence number. Once the watermark is reached, prb_reserve(),
> > >         prb_reserve_in_last(), and ftrace_dump_one() finalize the last
> > >         record and stop reserving descriptors or consuming trace entries
> > >         so the primary crash context and remaining trace buffer remain
> > >         intact.
> > > 
> > > --- a/kernel/printk/printk_ringbuffer.c
> > > +++ b/kernel/printk/printk_ringbuffer.c
> > > @@ -377,6 +377,90 @@ static struct prb_data_block *to_block(struct prb_data_ring *data_ring,
> > >  	return (void *)&data_ring->data[DATA_INDEX(data_ring, begin_lpos)];
> > >  }
> > >  
> > > +static atomic64_t printk_panic_seq = ATOMIC64_INIT(U64_MAX);
> > > +static bool printk_tail_frozen;
> > > +static bool printk_tail_full;
> > > +
> > > +/**
> > > + * printk_mark_panic_start - record the ring buffer sequence at crash start
> > > + *
> > > + * Pin the next reserved sequence number at the beginning of a top-level Oops,
> > > + * fatal warning, or panic so subsequent tail freezing can recycle older
> > > + * pre-crash records without overwriting the primary crash output.
> > >
> > > + * Context: Any context.
> > > + * Return: true if this call newly pinned the crash start sequence from
> > > + *         U64_MAX, false if a crash start sequence was already active.
> > > + */
> > > +bool printk_mark_panic_start(void)
> > > +{
> > > +	s64 panic_seq = atomic64_read(&printk_panic_seq);
> > > +	u64 first_seq, next_seq;
> > > +	bool pinned;
> > > +
> > > +	do {
> > > +		first_seq = prb_first_valid_seq(prb);
> > > +		if ((u64)panic_seq == U64_MAX) {
> > > +			next_seq = prb_next_reserve_seq(prb);
> > > +			pinned = true;
> > > +		} else if ((u64)panic_seq < first_seq) {
> > > +			next_seq = first_seq;
> > > +			pinned = false;
> > 
> > What scenario does this handle, please?
> > Why do we need to move the "pin" when there are concurrent callers?
> > What happens when the original caller clears the pin and
> > the other racy caller continues with panic()?
> > 
> > > +		} else {
> > > +			return false;
> > > +		}
> > 
> > 
> > 
> > 
> > > +	} while (!atomic64_try_cmpxchg(&printk_panic_seq, &panic_seq, next_seq));
> > 
> > Are the atomic64 operations safe in NMI? I would expect that they use
> > some locking.
> 
> To make it clear. I think that it is not safe on 32-bit system.
> This is why we used 32-bit lpos values internally in the ring buffer.
> Also we use struct latched_seq for "clear_seq" in the printk code.
> 
> > I am afraid that we might need another approach.
> > 
> > IMHO, it would be much easier when the caller knows whether it will
> > panic() or not. And the panicing caller would just freeze buffer so
> > that the next_seq will always stay there.
> 
> I know that your proposed design make the new API easier for use.
> You just remember next_seq at the beginning of a potential panic()
> message. And you freeze the buffer when you realized that it really
> ended in panic(), ...
> 
> But the proposed changes in the printk_ringbuffer code look complicated.
> They are not easy to review, definitely.
> 
> I feel that there must be an easier solution. For example,
> desc_push_tail() reads the state of the tail_id descriptor
> including the @seq number. It should be enough to compare it
> with the pinned sequence number and return failure when
> it is greater or equal.
> 
> One more variable might be set when the pinned sequence is reached.
> And prb_reserve() might then always fail at the very beginning
> when we could not make any more space reusable.
> 
> I am not sure why you touched so many other locations. I guess that
> you wanted to allow saving short strings when they would fit
> into the remaining free space. But I think that it is not worth
> the complexity. This feature should be used with a big log buffer
> so using few more bytes is negligible. And it might even be misleading
> when we store some random short string later.

Hi Petr,

Apologies for the late response.

Yes, I agree. This approach is racy, and the ring buffer changes are more
complex than needed.

To simplify both sides:

    - Drop printk_mark_panic_start(), printk_clear_panic_start(), and all
      per-task Oops/WARN tracking. Instead, have printk_freeze_tail(true)
      walk back from head_id to pin a trailing window of the existing ring
      buffer (e.g. up to 1/4 of DATA_SIZE and DESCS_COUNT). Because this
      only runs once on the panicking CPU, there are no concurrent writers,
      and storing the pinned sequence in an atomic_long_t via
      __u64seq_to_ulseq() keeps it NMI-safe on 32-bit. Freezing at next_seq
      would still let sys_info() overwrite an Oops or watchdog report
      printed just before panic/crash_kexec, whereas a trailing window
      preserves both the primary crash context and recent pre-crash logs
      while leaving 3/4 of the buffer for sys_info()

    - Drop the partial tail_lpos advance in data_push_tail() and the
      pre-check in prb_reserve(), and fail fast at the top of prb_reserve()
      and prb_reserve_in_last() once the full flag is set. One detail:
      because text_data_ring usually wraps before desc_ring (whenever
      average messages exceed 32 bytes), we still need the same seq >=
      pinned_seq check in both desc_push_tail() and data_make_reusable()

Does the above seem reasonable?

Kind regards,
-- 
Aaron Tomlin

